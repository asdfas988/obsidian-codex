$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "Adding Codex marketplace from $repoRoot"
codex plugin marketplace add "$repoRoot"

Write-Host "Installing obsidian-vault-rules@obsidian-codex"
codex plugin add obsidian-vault-rules@obsidian-codex

Write-Host "Done. Start a new Codex thread or restart/refresh the Codex app."
