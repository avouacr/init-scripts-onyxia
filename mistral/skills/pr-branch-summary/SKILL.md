---
name: pr-branch-summary
description: Load this skill when the user asks for a synthetic summary of a branch's changes to describe a pull request (PR title/description).
---

# PR branch summary

When the user asks for a summary of a branch's changes to describe a PR, follow these rules.

## 1. Inspect the real diff first

Never summarize from memory alone. Look at the actual changes, e.g.:

- `git log --oneline main..HEAD` (or the relevant base branch) for the commit list ;
- `git diff --stat main...HEAD` for the file inventory ;
- sample `git diff` on the main files to understand the nature of the changes.

## 2. Form: bullet points as complete sentences

- Write the description as **bullet points, each one a complete sentence** (with a subject and a verb) — not a succession of facts, noun phrases, or telegraphic fragments.
- One idea per bullet; no sub-lists, no file-by-file inventory.
- Keep it synthetic: roughly 4 to 8 bullets.
- Write in the user's language (French in this workspace).

## 3. Content: main facts only

- Focus on the **main changes**: new or reworked sections, corrections of false or outdated content, changes of practice or tooling, structural work.
- **Do not mention minor changes** (typos, formatting, alt-texts, line rewrapping, version bumps) unless the user explicitly asks for them.
- If relevant, at most one final bullet for points consciously left aside (deferred translations, known remaining issues).

## 4. Output: dump into a Markdown file

- Write the description into a Markdown file in **`/home/onyxia/work`**, named after the branch or PR (e.g. `/home/onyxia/work/PR-reprise-git.md`), with a `# <PR title>` heading followed by the bullets.
- Give the user the file path in your reply.
- Do not commit anything; the user handles Git.
