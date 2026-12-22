# kon

Dotfiles for a [Pi](https://pi.dev) coding agent. `kon` runs Pi with the config in
`agent/`, from any folder. Plain `pi` keeps its own config in `~/.pi`.

## Set up a machine

```bash
git clone https://github.com/atirelli3/archx-dotfiles ~/.archx-dotfiles
~/.archx-dotfiles/kon/setup.sh
```

`setup.sh` installs what is missing, links `kon` into `~/.local/bin`, asks for your Exa key and
runs `check.sh`. Run it again any time: after a `git pull`, or to repair a setup. It supports
Linux with apt, dnf or pacman, and macOS with Homebrew.

| Installed | Where |
|---|---|
| git, jq, curl, python3, and libatomic for Node, if missing | system packages, with sudo |
| Node, if missing or too old | `~/.local/share/kon` |
| Pi, RTK, uv, yt-dlp | `~/.local/bin` |
| Pi packages, PDF tools | this folder |
| Chromium | Playwright's cache; on apt systems also its libraries, with sudo |

It pins Pi to the version `kon` needs, so it replaces a different `pi` in `~/.local`.

Then log in once per machine: run `kon`, then `/login anthropic` and `/login opencode-go`.

## What is synced

Git carries the configuration, not your data:

| Synced | Stays on the machine (gitignored) |
|---|---|
| `agent/settings.json`, `mcp.json`, `hermes-memory-config.json` | `agent/auth.json`, `extensions/web-search/auth.json`: your keys |
| `agent/agents/`, and our own `agent/extensions/` | `agent/sessions/`, `pi-hermes-memory/`, `projects-memory/` |
| pinned versions in `package-lock.json` and `setup.sh` | `node_modules/`, `agent/git/`, `agent/skills/`: downloaded by `setup.sh` |

Pi writes some choices, such as the default model, into `agent/settings.json`. They show up in
`git diff`: commit them to share them, or `git checkout agent/settings.json` to drop them.

Keys live in files because subagents run in new panes, which may not see exported variables.

## Use

| Do | How |
|---|---|
| Start, continue, one-off prompt | `kon`, `kon -c`, `kon -p "..."` |
| Type a message / leave the prompt | `i` / `Esc` |
| Every neo-pi shortcut | `<leader> ?`, or `/neo-pi` |
| Cycle Claude and Go models | `Ctrl+P` |
| Prompt snippets | `Alt+S` |
| Start a subagent | ask for one, or `/subagent scout <task>` |
| Deep research with Exa Agent (billed per run) | ask for "deep research" |
| Browser tools (off by default) | `/browser on` |
| Memory status, import old sessions | `/memory-maintenance`, `/memory-index-sessions` |
| Turn bash-guard off or on | `/bash-guard` |
| Ponytail level: less code, or off | `/ponytail lite`, `full`, `ultra`, `off` |
| RTK settings and savings | `/rtk`, `/rtk stats` |

## Subagent panes

Subagents open in panes of the terminal multiplexer you run `kon` in. Neither one is required for
the rest of `kon`, and `setup.sh` installs neither.

| Where you run `kon` | Subagents |
|---|---|
| a TUIOS pane | TUIOS panes. tmux does not need to be installed |
| a tmux session | tmux panes. For Shift+Enter, set `extended-keys on` in tmux |
| a plain terminal | not available |

The subagents extension only speaks tmux commands, so in TUIOS `kon` starts through
`tuios tmux-shim`, where TUIOS itself answers them. Messages may still say "tmux".

TUIOS decides where its panes go. With `[agents.permissions] mode = "strict"` in the TUIOS
config, the pane needs the `read` and `write` grants. Subagents do not work with
`kon --no-session`.

## Models

Main session: Opus 5.6. Worker and researcher: Sonnet 5.6. Scout and Hermes background
calls: Haiku 5.5. Change them in `agent/settings.json`, `agent/agents/*.md` and
`agent/hermes-memory-config.json`.

## bash-guard

Asks before deletion, sudo, `git push`, hard reset, `git clean`, disk tools, process kills,
infrastructure deletes and downloads piped to a shell. Reads, pipes, redirects and `git commit`
run freely. While it is off, catastrophic commands such as `rm -rf` stay blocked, and in `kon -p`
risky commands are always blocked. Rules: `agent/extensions/bash-guard/rules.ts`.

It is a heuristic for the main session's shell commands, not a sandbox. File edits are not
checked. Subagents do not load it: they use `safe_bash`, which has a shorter block list.

## RTK and ponytail

[RTK](https://github.com/rtk-ai/rtk) shortens the output of common commands before the model reads
it. If a result looks incomplete, turn it off in `/rtk`. bash-guard also recognises commands that
RTK has rewritten.

Ponytail tells the agent to write the smallest change that works. Its default level is in
`~/.config/ponytail`, shared with ponytail in other agents on the same machine.

Subagents load neither.

## Update

Do not run `pi update` blindly. neo-pi patches Pi's internals and supports a fixed range, listed
as `piVersions` in its `package.json`. To update:

1. Change versions in `package.json`, then run `npm install`.
2. Change `PI_VERSION` or `RTK_VERSION` in `setup.sh`.
3. Run `./setup.sh`. Its check fails if Pi is outside neo-pi's range or an extension breaks.
4. Commit, then `git pull && ./setup.sh` on your other machines.

## Sources

- [pi-config](https://github.com/amosblomqvist/pi-config): ask-user-question, custom-header, browser,
  prompt-snippets, web-fetch and the skills. It has no license, so `setup.sh` downloads them at a
  pinned commit and git ignores them. Local edits to them are not synced.
- [pi-interactive-subagents](https://github.com/amosblomqvist/pi-interactive-subagents) (MIT):
  the agent files in `agent/agents`, with other models and `safe_bash`.
- [input-enhanced](https://github.com/EJX537/neo-pi) at e7f208b (MIT).
- Packages: neo-pi, dynamic-bash-cell, pi-hermes-memory, pi-interactive-subagents, ponytail,
  pi-rtk-optimizer.
