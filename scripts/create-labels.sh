#!/usr/bin/env bash
# Create the workflow labels. Usage: ./scripts/create-labels.sh OWNER/REPO
set -euo pipefail
repo="${1:?usage: create-labels.sh OWNER/REPO}"

create() {
  gh api "repos/$repo/labels" -f name="$1" -f color="$2" -f description="$3" >/dev/null
  echo "created $1"
}

create ready 0e8a16 'Approved for an agent'
create agent-blocked d93f0b "Agent needs the maintainer's input"
create needs-spec fbca04 'Too vague to start'
