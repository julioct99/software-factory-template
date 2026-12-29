#!/usr/bin/env bash
# The full pre-push check: lint, format check, tests, build. CI runs exactly this.
set -euo pipefail
cd "$(dirname "$0")/.."

for script in scripts/*.sh; do bash -n "$script"; done
python3 -m json.tool .claude/settings.json >/dev/null

# TODO: add your project's lint, format check, tests and build below.
echo "check.sh: scripts and settings are valid"
