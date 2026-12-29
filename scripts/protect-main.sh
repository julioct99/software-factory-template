#!/usr/bin/env bash
# Require a PR with a passing check to change main. Needs admin rights.
# Usage: ./scripts/protect-main.sh OWNER/REPO
set -euo pipefail
repo="${1:?usage: protect-main.sh OWNER/REPO}"

gh api -X PUT "repos/$repo/branches/main/protection" --input - >/dev/null <<'JSON'
{
  "required_status_checks": { "strict": true, "contexts": ["Check"] },
  "enforce_admins": true,
  "required_pull_request_reviews": { "required_approving_review_count": 0 },
  "restrictions": null,
  "allow_force_pushes": false,
  "allow_deletions": false
}
JSON
echo "main is protected"
