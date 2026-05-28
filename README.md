# Obsidian Codex

Codex marketplace repository for the `obsidian-vault-rules` plugin.

This plugin adds an Obsidian vault rules skill to Codex. It embeds the rules from `CLAUDE.md` and `SCHEMA.md`, including vault structure, required frontmatter, terminology preferences, wiki page schema, and `wiki/INDEX.md` update guidance.

## One-Command Install

On Windows:

```powershell
git clone https://github.com/asdfas988/obsidian-codex.git
cd obsidian-codex
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

On macOS/Linux:

```bash
git clone https://github.com/asdfas988/obsidian-codex.git
cd obsidian-codex
bash ./install.sh
```

After installing, start a new Codex thread or restart/refresh the Codex app so the newly installed plugin and skill are loaded.

## Manual Install

From the cloned repository root:

```bash
codex plugin marketplace add .
codex plugin add obsidian-vault-rules@obsidian-codex
```

## Important Vault Path Note

The skill currently references this vault path:

```text
G:\我的云端硬盘\笔记
```

If another computer uses a different Obsidian vault path, edit:

```text
plugins/obsidian-vault-rules/skills/obsidian-vault-rules/SKILL.md
```

Change `G:\我的云端硬盘\笔记` to that computer's actual vault path, or replace it with a more general description if you want the rules to be portable across machines.

## Included Rules

The original rule snapshots are bundled here:

- `plugins/obsidian-vault-rules/skills/obsidian-vault-rules/references/CLAUDE.md`
- `plugins/obsidian-vault-rules/skills/obsidian-vault-rules/references/SCHEMA.md`

## Update After Edits

If you edit the plugin after it is installed, reinstall it from this marketplace:

```bash
codex plugin add obsidian-vault-rules@obsidian-codex
```

Then open a new Codex thread so the updated skill metadata is picked up.
