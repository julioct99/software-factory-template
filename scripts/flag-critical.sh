#!/usr/bin/env bash
# Add or remove the `risk:critical` label on a PR, by the paths it touches (.github/critical-paths).
# Run by .github/workflows/risk.yml. Usage: ./scripts/flag-critical.sh OWNER/REPO PR_NUMBER
set -euo pipefail
cd "$(dirname "$0")/.."
repo="${1:?usage: flag-critical.sh OWNER/REPO PR_NUMBER}"
pr="${2:?usage: flag-critical.sh OWNER/REPO PR_NUMBER}"
label='risk:critical'

patterns="$(grep -vE '^[[:space:]]*(#|$)' .github/critical-paths)"
# Renamed files count under both names.
files="$(gh api --paginate "repos/$repo/pulls/$pr/files?per_page=100" \
  --jq '.[] | .filename, (.previous_filename // empty)')"
total="$(gh api "repos/$repo/pulls/$pr" --jq .changed_files)"

matches="$(grep -iE -f <(printf '%s\n' "$patterns") <<<"$files" || [ $? -eq 1 ])"
# GitHub lists at most 3000 files. Beyond that, assume the worst.
if [ "$total" -gt 3000 ]; then matches="more than 3000 files changed"; fi

if [ -n "$matches" ]; then
  gh api "repos/$repo/issues/$pr/labels" -f "labels[]=$label" >/dev/null
  printf 'critical:\n%s\n' "$matches"
else
  current="$(gh api --paginate "repos/$repo/issues/$pr/labels" --jq '.[].name')"
  if grep -qxF "$label" <<<"$current"; then
    gh api -X DELETE "repos/$repo/issues/$pr/labels/$label" >/dev/null
  fi
  echo "not critical"
fi
