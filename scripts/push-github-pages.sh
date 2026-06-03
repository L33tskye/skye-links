#!/usr/bin/env bash
set -euo pipefail

TOKEN_FILE="/Users/skyethoth/Library/Mobile Documents/com~apple~CloudDocs/Zee Obsidian/SkyeVault/30 AI/Zee API tokens.md"
REPO_URL="https://github.com/L33tskye/skye-links.git"

if [[ ! -f "$TOKEN_FILE" ]]; then
  echo "Token file not found: $TOKEN_FILE" >&2
  exit 1
fi

TOKEN="$(
  sed -n 's/.*GITHUB_TOKEN:[[:space:]]*//p' "$TOKEN_FILE" |
    tail -n 1 |
    tr -d '`[:space:]'
)"

if [[ -z "$TOKEN" || "$TOKEN" == "PASTE_GITHUB_TOKEN_HERE" ]]; then
  echo "Add a GitHub token to GITHUB_TOKEN in: $TOKEN_FILE" >&2
  exit 1
fi

git push "https://x-access-token:${TOKEN}@github.com/L33tskye/skye-links.git" main
git remote set-url origin "$REPO_URL"
