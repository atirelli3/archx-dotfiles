#!/usr/bin/env bash
# Set up kon on a new machine, or bring an existing one up to date. Safe to run again.
# Linux (apt, dnf, pacman) and macOS (Homebrew). Everything except system packages goes in $HOME.
set -euo pipefail

PI_VERSION=1.11.0 # neo-pi limits this: see "Update" in README.md
RTK_VERSION=1.4.0
NODE_VERSION=26.15.1 # installed only when Node is missing or older than Pi needs
NODE_MIN=22.19.0
PI_CONFIG_COMMIT=f82da563ab05d66729492d64c7ed4e96db3663f3 # github.com/amosblomqvist/pi-config

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
bin="$HOME/.local/bin"
login_path="$PATH"
export PATH="$bin:$PATH"
cd "$repo"
mkdir -p "$bin"

step() { printf '\n\033[1m==> %s\033[0m\n' "$*"; }
note() { notes+=("$*"); }
die() { printf 'setup: %s\n' "$*" >&2; exit 1; }
has() { command -v "$1" >/dev/null 2>&1; }
notes=()

as_root() {
	if [[ $EUID -eq 0 ]]; then "$@"; else sudo "$@"; fi
}

# system_install <package>...
system_install() {
	step "System packages: $*"
	if has brew; then
		brew install "$@"
	elif has apt-get; then
		as_root apt-get update -qq
		as_root apt-get install -y -qq "$@"
	elif has dnf; then
		as_root dnf install -y "$@"
	elif has pacman; then
		as_root pacman -S --needed --noconfirm "${@/python3/python}"
	else
		die "install these first: $*"
	fi
}

install_system_packages() {
	local tool missing=()
	for tool in git tmux jq curl python3 tar; do has "$tool" || missing+=("$tool"); done
	[[ ${#missing[@]} -eq 0 ]] || system_install "${missing[@]}"
}

node_is_recent() {
	has node && has npm &&
		[[ "$(printf '%s\n' "$NODE_MIN" "$(node -p process.versions.node)" | sort -V | head -n1)" == "$NODE_MIN" ]]
}

install_node() {
	node_is_recent && return
	step "Node $NODE_VERSION"
	local os arch name tmp
	case "$(uname -s)" in Linux) os=linux ;; Darwin) os=darwin ;; *) die "unsupported system: $(uname -s)" ;; esac
	case "$(uname -m)" in x86_64) arch=x64 ;; aarch64 | arm64) arch=arm64 ;; *) die "unsupported CPU: $(uname -m)" ;; esac
	name="node-v$NODE_VERSION-$os-$arch"
	tmp="$(mktemp -d)"
	curl -fsSL "https://nodejs.org/dist/v$NODE_VERSION/$name.tar.gz" -o "$tmp/$name.tar.gz"
	curl -fsSL "https://nodejs.org/dist/v$NODE_VERSION/SHASUMS256.txt" | grep " $name.tar.gz\$" >"$tmp/sum"
	(cd "$tmp" && if has sha256sum; then sha256sum -c sum; else shasum -a 256 -c sum; fi) || die "Node checksum mismatch"
	mkdir -p "$HOME/.local/share/kon"
	tar -xzf "$tmp/$name.tar.gz" -C "$HOME/.local/share/kon"
	rm -rf "$tmp"
	ln -sfn "$HOME/.local/share/kon/$name/bin/"{node,npm,npx} "$bin/"
	hash -r
	# Minimal Linux installs lack libatomic, which Node's own builds link to.
	node --version >/dev/null 2>&1 || system_install "$(has apt-get && echo libatomic1 || echo libatomic)"
	node --version >/dev/null || die "the downloaded Node does not run here"
}

install_tools() {
	if [[ "$(pi --version 2>/dev/null)" != "$PI_VERSION" ]]; then
		step "Pi $PI_VERSION"
		npm install -g --prefix "$HOME/.local" --ignore-scripts "@earendil-works/pi-coding-agent@$PI_VERSION"
	fi
	if [[ "$(rtk --version 2>/dev/null)" != "rtk $RTK_VERSION" ]]; then
		step "RTK $RTK_VERSION"
		curl -fsSL "https://raw.githubusercontent.com/rtk-ai/rtk/v$RTK_VERSION/install.sh" |
			RTK_VERSION="v$RTK_VERSION" RTK_INSTALL_DIR="$bin" sh
	fi
	if ! has uv; then
		step "uv"
		curl -LsSf https://astral.sh/uv/install.sh | env UV_INSTALL_DIR="$bin" UV_NO_MODIFY_PATH=1 sh
	fi
	has yt-dlp || { step "yt-dlp"; uv tool install yt-dlp; }
}

# pi-config has no license, so its files are downloaded here and never committed.
fetch_pi_config() {
	local stamp=agent/.pi-config-commit tmp path
	[[ "$(cat "$stamp" 2>/dev/null)" == "$PI_CONFIG_COMMIT" ]] && return
	step "pi-config extensions and skills"
	tmp="$(mktemp -d)"
	mkdir -p agent/skills
	git init -q "$tmp"
	git -C "$tmp" fetch -q --depth 1 https://github.com/amosblomqvist/pi-config "$PI_CONFIG_COMMIT"
	git -C "$tmp" checkout -q FETCH_HEAD
	for path in extensions/{ask-user-question.ts,custom-header.ts,prompt-snippets,browser,web-fetch} \
		skills/{analyze-sessions,pdf-reader,web-debug,youtube-transcript}; do
		cp -R "$tmp/$path" "agent/${path%/*}/"
	done
	# Their dependencies are in our package.json, and kon's files are not in ~/.pi.
	rm -f agent/extensions/{browser,web-fetch}/package{,-lock}.json
	for path in agent/skills/{analyze-sessions,youtube-transcript}/SKILL.md; do
		sed 's|~/.pi/agent|$PI_CODING_AGENT_DIR|g' "$path" >"$tmp/edited" && cp "$tmp/edited" "$path"
	done
	path=agent/skills/analyze-sessions/scripts/sessions.py
	sed 's|expanduser("~/.pi/agent/sessions")|expandvars("$PI_CODING_AGENT_DIR/sessions")|' "$path" >"$tmp/edited"
	grep -q 'expandvars("$PI_CODING_AGENT_DIR' "$tmp/edited" || die "sessions.py changed upstream: update fetch_pi_config"
	cp "$tmp/edited" "$path"
	rm -rf "$tmp"
	echo "$PI_CONFIG_COMMIT" >"$stamp"
}

install_repo_dependencies() {
	step "Pi packages and skills"
	npm ci --ignore-scripts --no-audit --no-fund
	PI_CODING_AGENT_DIR="$repo/agent" pi update --extensions
	local venv=agent/skills/pdf-reader/.venv
	[[ -x $venv/bin/python ]] || uv venv --quiet "$venv"
	uv pip install --quiet --python "$venv/bin/python" -r agent/skills/pdf-reader/requirements.txt

	step "Chromium for the browser tool"
	if has apt-get; then
		npx playwright-core install --with-deps chromium
	else
		npx playwright-core install chromium
	fi
	node --input-type=module -e '
		import { chromium } from "playwright-core";
		await (await chromium.launch()).close();
	' 2>/dev/null || note "Chromium does not start: install its system libraries, or do without /browser."
}

link_command() {
	step "kon command"
	[[ ! -e "$bin/kon" || -L "$bin/kon" ]] || die "$bin/kon exists and is not a link: move it away first"
	ln -sfn "$repo/bin/kon" "$bin/kon"
	[[ ":$login_path:" == *":$bin:"* ]] || note "Add $bin to your PATH, for example in ~/.profile or ~/.zshenv."
}

store_exa_key() {
	local file=agent/extensions/web-search/auth.json key="${EXA_API_KEY:-}"
	[[ -s $file ]] && return
	if [[ -z $key && -t 0 ]]; then
		step "Exa key for web search (input is hidden, Enter to skip)"
		read -rsp "Key from https://dashboard.exa.ai/api-keys: " key
		echo
	fi
	if [[ -z $key ]]; then
		note "Web search is off until you run setup.sh again with an Exa key."
		return
	fi
	(umask 077 && KEY="$key" jq -n '{ exa_api_key: env.KEY }' >"$file")
}

check_terminal() {
	if ! grep -qsE '^[^#]*extended-keys' ~/.tmux.conf ~/.config/tmux/tmux.conf; then
		note "For Shift+Enter in tmux, add to ~/.tmux.conf: set -g extended-keys on"
	fi
	if has fc-list && [[ "$(fc-list)" != *[Nn]erd* ]]; then
		note "No Nerd Font found. Install one, or set PI_NERD_FONTS=0 for plain characters."
	fi
	if [[ ! -s agent/auth.json || "$(jq length agent/auth.json)" == 0 ]]; then
		note "Log in: run kon, then /login anthropic and /login opencode-go."
	fi
}

install_system_packages
install_node
install_tools
fetch_pi_config
install_repo_dependencies
link_command
store_exa_key
check_terminal
step "Check"
./check.sh

step "Done. Start with: kon"
for n in "${notes[@]+"${notes[@]}"}"; do echo "  - $n"; done
