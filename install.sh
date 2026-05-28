#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Adding Codex marketplace from $repo_root"
codex plugin marketplace add "$repo_root"

echo "Installing obsidian-vault-rules@obsidian-codex"
codex plugin add obsidian-vault-rules@obsidian-codex

echo "Done. Start a new Codex thread or restart/refresh the Codex app."
