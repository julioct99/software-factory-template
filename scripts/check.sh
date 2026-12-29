#!/usr/bin/env bash
# The full pre-push check: lint, format check, tests, build. CI runs exactly this.
set -euo pipefail
cd "$(dirname "$0")/.."

# The template has no app, so it checks its own files. A project created from it has another name,
# and fails below until this script is filled in.
repo="${GITHUB_REPOSITORY:-$(git remote get-url origin 2>/dev/null || true)}"
case "${repo%.git}" in
  *julioct99/software-factory-template)
    for script in scripts/*.sh; do bash -n "$script"; done
    python3 -m json.tool .claude/settings.json >/dev/null
    echo "check.sh: template files are valid"
    exit 0
    ;;
esac

# TODO: add your commands, then delete the block above and the two lines below.
echo "check.sh is not configured yet" >&2
exit 1
