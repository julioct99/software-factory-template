#!/usr/bin/env bash
# Create an issue labelled `needs-spec`, unless one with the same title exists, open or closed.
# Usage: ./scripts/create-issue.sh OWNER/REPO TITLE BODY_FILE
set -euo pipefail
usage='usage: create-issue.sh OWNER/REPO TITLE BODY_FILE'
repo="${1:?$usage}"
title="${2:?$usage}"
body="${3:?$usage}"
[ -s "$body" ] || { echo "create-issue.sh: $body is missing or empty" >&2; exit 1; }

# Page by hand: some cloud sessions cut `gh api --paginate` short without an error.
page=1
while :; do
  batch="$(gh api "repos/$repo/issues?state=all&per_page=100&page=$page")"
  existing="$(TITLE="$title" python3 -c '
import json, os, sys
for issue in json.load(sys.stdin):
    same = issue["title"].strip().lower() == os.environ["TITLE"].strip().lower()
    if same and "pull_request" not in issue:
        print(issue["number"], issue["html_url"])
        break' <<<"$batch")"
  if [ -n "$existing" ]; then echo "exists #$existing"; exit 0; fi
  count="$(python3 -c 'import json, sys; print(len(json.load(sys.stdin)))' <<<"$batch")"
  [ "$count" -eq 100 ] || break
  page=$((page + 1))
done

gh api "repos/$repo/issues" -f title="$title" -F body=@"$body" -f 'labels[]=needs-spec' \
  --jq '"created #\(.number) \(.html_url)"'
