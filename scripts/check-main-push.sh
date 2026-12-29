#!/usr/bin/env bash
# Fail if a push to main contains a commit that didn't come from a merged PR, or rewrote history.
# Run by .github/workflows/main-guard.yml, in a full clone.
# Usage: ./scripts/check-main-push.sh OWNER/REPO BEFORE_SHA AFTER_SHA
set -euo pipefail
usage='usage: check-main-push.sh OWNER/REPO BEFORE_SHA AFTER_SHA'
repo="${1:?$usage}"
before="${2:?$usage}"
after="${3:?$usage}"

if [[ "$before" =~ ^0+$ ]]; then echo "first push to main: nothing to compare"; exit 0; fi
if ! git merge-base --is-ancestor "$before" "$after" 2>/dev/null; then
  echo "::error::main was force-pushed: $before is no longer part of it"
  exit 1
fi

merged_prs() {
  gh api "repos/$repo/commits/$1/pulls" \
    --jq '[.[] | select(.merged_at != null and .base.ref == "main") | .number] | join(" ")'
}

# Only main's own line of commits: a merge commit stands for everything its PR brought in.
commits="$(git rev-list --first-parent "$before..$after")"
direct=0
for sha in $commits; do
  prs=""
  # GitHub can take a moment to link a commit to its PR.
  for wait in 0 5 15 30; do
    sleep "$wait"
    prs="$(merged_prs "$sha")"
    if [ -n "$prs" ]; then break; fi
  done
  if [ -n "$prs" ]; then
    echo "ok ${sha:0:7}: PR $prs"
  else
    echo "::error::${sha:0:7} reached main without a merged PR"
    direct=1
  fi
done
exit "$direct"
