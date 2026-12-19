---
name: commit
description: Review git state, compose a commit message following repository conventions, and commit directly. Use when the user wants to commit, says "commit", or asks for a commit message.
argument-hint: (none)
---

# Commit

Review git state, stage the relevant files, and commit. Running this skill is the user's explicit request to commit.

## Process

### 1. Gather Git State

Run in parallel:

```bash
git status
git diff --staged
git diff
git log --oneline -5
```

If no changes are staged or modified, inform the user and stop.

### 2. Analyze Changes

- What files are modified, added, or deleted?
- What is the nature of the changes? (new feature, fix, refactor, docs, etc.)
- Why were these changes made? (infer from context)
- Are there files to exclude? (runtime theme changes, unrelated edits, secrets)

### 3. Write Commit Message

Format:

```
<title - imperative mood, MUST be ≤50 chars>

Why:

<brief motivation, MUST hard-wrap at 72 chars>

This commit:

- <bullet points, MUST hard-wrap at 72 chars>
- <only uncommitted changes, not already-committed work>
```

**Title:** imperative mood, no period, capitalize first letter. No prefix — just a clear summary. **ALWAYS stay within 50 characters — no exceptions.** Count the characters before writing.

**Body:** explain WHY not just WHAT, bullet points for multiple changes. **ALWAYS hard-wrap every line at 72 characters — no exceptions.** This includes bullet points, prose, and the "Why:" section.

### 4. Stage and Commit

- Stage files by name. Never use `git add -A` or `git add .`.
- Stage only files that belong to the work in this session. Leave unrelated edits unstaged.
- Commit with the message via heredoc: `git commit -F - <<'EOF'`.
- Run `git status` afterward and report the commit hash and any files left unstaged.

## Notes

- Never push, amend, rebase, or reset.
- If a hook fails, fix the cause and create a new commit. Do not use `--no-verify`.
- For trivial changes (typos, one-line fixes), a title-only message is fine.
- Don't include file lists in commit messages unless they add clarity.
<!-- catalog: commit v1 -->
