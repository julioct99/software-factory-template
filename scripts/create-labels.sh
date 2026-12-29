#!/usr/bin/env bash
# Create or update the workflow labels. Safe to run again. Usage: ./scripts/create-labels.sh OWNER/REPO
set -euo pipefail
repo="${1:?usage: create-labels.sh OWNER/REPO}"

label() {
  if gh api "repos/$repo/labels/$1" >/dev/null 2>&1; then
    gh api -X PATCH "repos/$repo/labels/$1" -f color="$2" -f description="$3" >/dev/null
    echo "updated $1"
  else
    gh api "repos/$repo/labels" -f name="$1" -f color="$2" -f description="$3" >/dev/null
    echo "created $1"
  fi
}

label ready 0e8a16 'Approved for an agent'
label agent-blocked d93f0b "Agent needs the maintainer's input"
label needs-spec fbca04 'Too vague to start, or not approved yet'
label risk:critical b60205 'Touches a critical path: review with care'
