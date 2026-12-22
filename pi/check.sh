#!/usr/bin/env bash
# Smoke test: unit tests, then load every extension in Pi and check that nothing failed.
set -euo pipefail
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
npm test --silent

node -e '
	const { min, max } = require("./node_modules/neo-pi/package.json").piVersions;
	const n = (v) => v.split(".").reduce((sum, part) => sum * 1000 + Number(part), 0);
	const pi = process.argv[1];
	if (n(pi) < n(min) || n(pi) > n(max)) {
		console.error(`FAIL: neo-pi supports pi ${min} to ${max}, not ${pi}`);
		process.exit(1);
	}
' "$(pi --version)"

# A placeholder key is enough: listing models and commands makes no model call.
export ANTHROPIC_API_KEY="${ANTHROPIC_API_KEY:-placeholder}"
errors="$(mktemp)"
trap 'rm -f "$errors"' EXIT
commands="$({ echo '{"id":"1","type":"get_commands"}'; sleep 5; } | timeout 40 bin/kon --mode rpc --no-session 2>"$errors" || true)"

if grep -i "failed to load" "$errors" || grep '"type":"extension_error"' <<<"$commands"; then
	echo "FAIL: an extension did not load" >&2
	exit 1
fi
for name in neo-pi bash-guard browser subagent memory-insights ponytail rtk skill:pdf-reader skill:web-debug; do
	grep -q "\"name\":\"$name\"" <<<"$commands" || { echo "FAIL: /$name is missing" >&2; exit 1; }
done
echo "OK: tests pass and all extensions load on pi $(pi --version)"
