#!/usr/bin/env bash
# Install dependencies. Run by the SessionStart hook in cloud sessions and by CI.
set -euo pipefail
cd "$(dirname "$0")/.."

# TODO: e.g. npm ci, uv sync, go mod download
echo "setup.sh: nothing to install yet"
