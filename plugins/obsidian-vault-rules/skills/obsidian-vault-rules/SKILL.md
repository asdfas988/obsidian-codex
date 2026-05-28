---
name: obsidian-vault-rules
description: Apply the user's Obsidian vault operating manual and wiki schema when Codex works on G:\我的云端硬盘\笔记, Obsidian Markdown notes, frontmatter, wiki pages, wiki/INDEX.md, note creation, note cleanup, terminology normalization, or tasks that mention CLAUDE.md, SCHEMA.md, vault rules, daily/, notes/, projects/, archive/, raw/, output/, concepts/, entities/, or topics/.
---

# Obsidian Vault Rules

## Overview

Use these rules as the default operating contract for the user's Obsidian vault at `G:\我的云端硬盘\笔记`. The source snapshots are bundled in `references/CLAUDE.md` and `references/SCHEMA.md`; read them when exact wording matters or the user asks to inspect the original rules.

If the user asks to refresh the plugin rules, re-read the live files at `G:\我的云端硬盘\笔记\CLAUDE.md` and `G:\我的云端硬盘\笔记\SCHEMA.md`, then update this skill and its references.

## Vault Structure

- `daily/`: daily notes named `YYYY-MM-DD.md`.
- `notes/`: flat knowledge notes organized by tags and links.
- `projects/`: active projects, one project per subfolder.
- `archive/`: completed projects and outdated notes.
- `raw/`: source material for wiki pages.
- `output/`: generated output; when creating a note here, update the matching vault index file.
- `wiki/`: structured wiki pages and `wiki/INDEX.md`.

## General Note Rules

- Every note must include frontmatter fields: `title`, `tags`, `created`, `type`, `summary`.
- General note `type` must be one of `fleeting`, `literature`, or `permanent`.
- New notes must start with complete frontmatter.
- Files under `notes/` are original notes. Do not modify their body content unless the user explicitly confirms. It is allowed to update frontmatter, such as missing `tags` or `summary`.
- Move completed projects into `archive/` when the user asks to complete or archive a project.

## Terminology

- Use `RAG`; do not use `检索增强生成`.
- Use `LLM`; do not use `大模型`.
- Use `vault`; do not use `知识库`.

Apply terminology normalization in new writing and flag mismatches when reviewing existing notes. Do not rewrite protected note bodies without confirmation.

## Wiki Schema

- Concept pages go in `wiki/concepts/` and use lowercase English slugs with hyphens, for example `wiki/concepts/retrieval-augmented-generation.md`.
- Entity pages go in `wiki/entities/`; people should use English full names when possible, for example `wiki/entities/andrej-karpathy.md`.
- Topic pages go in `wiki/topics/`, for example `wiki/topics/ai-knowledge-management-tools.md`.
- Every wiki article must include frontmatter fields: `title`, `type`, `tags`, `sources`, `created`, `updated`, `summary`.
- Wiki `type` must be one of `concept`, `entity`, or `topic`, and should match its folder.
- Use domain tags `#ai`, `#programming`, `#product`, `#business`.
- Use status tags `#stub` for drafts or `#mature` for mature pages.
- Do not invent new top-level tags. If a new top-level tag is truly needed, update the schema first.

Use this wiki frontmatter template:

```yaml
---
title: 文章标题
type: concept | entity | topic
tags: [标签1, 标签2]
sources: [raw/中的源文件路径]
created: YYYY-MM-DD
updated: YYYY-MM-DD
summary: 一句话摘要
---
```

## Wiki Writing Rules

- When a concept with an existing wiki page is first mentioned, use `[[链接]]`.
- In the same article, link the same concept only on its first mention.
- If a mentioned concept has no wiki page, create a `stub` page when the task includes wiki expansion or note creation.
- Concept page structure: 定义 → 核心要点 → 和其他概念的关系 → 参考源.
- Entity page structure: 简介 → 关键贡献 → 相关概念/实体 → 参考源.
- Topic page structure: 概述 → 多角度分析 → 结论 → 参考源.
- After adding or modifying wiki pages, update `wiki/INDEX.md`.
- `wiki/INDEX.md` should list all wiki pages by category with one-sentence summaries.

## Default Workflows

When creating a general note:

1. Choose the correct folder from the vault structure.
2. Add complete frontmatter before body content.
3. Use the approved terminology.
4. Update the relevant index if the note is generated under `output/`.

When creating or editing a wiki page:

1. Choose `concept`, `entity`, or `topic` and use the matching folder.
2. Use schema-compliant frontmatter.
3. Add or maintain `sources` pointing to `raw/` material when available.
4. Use `#stub` unless the page is clearly mature.
5. Apply wikilink rules.
6. Rebuild or update `wiki/INDEX.md`.

When reviewing existing vault files:

1. Check folder naming, filename conventions, frontmatter, type values, tags, terminology, and index freshness.
2. Separate safe frontmatter fixes from body-content changes that need user confirmation.
3. Preserve user content and unrelated changes.
