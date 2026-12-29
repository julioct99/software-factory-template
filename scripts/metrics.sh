#!/usr/bin/env bash
# How the factory is doing, from GitHub's own data. Read-only.
# Usage: ./scripts/metrics.sh OWNER/REPO [BRANCH_PREFIX]
set -euo pipefail
repo="${1:?usage: metrics.sh OWNER/REPO [BRANCH_PREFIX]}"
prefix="${2:-issue-}"

prs="$(gh api --paginate "repos/$repo/pulls?state=all&per_page=100" --jq '.[]
  | [.number, .state, (.merged_at // "-"), .created_at, .head.ref,
     (if .merged_at then ((.merged_at|fromdate) - (.created_at|fromdate)) / 3600 else 0 end),
     (any(.labels[]; .name == "risk:critical"))] | @tsv')"

merged=0 open=0 closed=0 critical=0 clean=0 hours=()
while IFS=$'\t' read -r number state merged_at created ref h crit; do
  [[ "$ref" == "$prefix"* ]] || continue
  if [ "$merged_at" != "-" ]; then
    merged=$((merged + 1)); hours+=("$h")
    if [ "$crit" = true ]; then critical=$((critical + 1)); fi
    late="$(gh api --paginate "repos/$repo/pulls/$number/commits?per_page=100" \
      --jq ".[] | select(.commit.committer.date > \"$created\") | .sha")"
    if [ -z "$late" ]; then clean=$((clean + 1)); fi
  elif [ "$state" = open ]; then open=$((open + 1))
  else closed=$((closed + 1)); fi
done <<<"$prs"

blocked="$(gh api --paginate "repos/$repo/issues/events?per_page=100" \
  --jq '.[] | select(.event == "labeled" and .label.name == "agent-blocked") | .issue.number' | sort -u | grep -c . || true)"
median="-"
if [ "$merged" -gt 0 ]; then
  median="$(printf '%s\n' "${hours[@]}" | sort -g |
    awk '{a[NR]=$1} END {m=int((NR+1)/2); printf "%.1f", NR%2 ? a[m] : (a[m]+a[m+1])/2}')"
fi

cat <<OUT
PRs from $prefix* branches
  merged                          $merged
  merged with no later commits    $clean
  merged and critical             $critical
  open                            $open
  closed without merging          $closed
  median hours from open to merge $median
Issues ever marked agent-blocked  $blocked
OUT
