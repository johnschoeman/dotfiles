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
- Is there a ticket? Look in the ID convention in `docs/agents/issue-tracker.md`, the branch name, the conversation and the user's request.

### 2a. Branch Check

Skip this step when the repo's `CLAUDE.md` states a different branching workflow, such as trunk-based development.

Check the current branch. When it is `main` or `master`, create a branch before committing: `git switch -c <name>`. Name it after the ticket ID and a short slug when a ticket exists. Never commit on the default branch.

### 2b. Ticket Check

Skip this step when step 2 found a ticket, the repo has no issue tracker (`docs/agents/issue-tracker.md` is absent), or the user said not to use one.

When there is no ticket, ask the user before committing, with `AskUserQuestion`. Options:

- **Create a ticket (Recommended):** create one in the repo's tracker, following `docs/agents/issue-tracker.md`. Title it from the commit summary, put the Why text in the description and add it to the repo's project when one exists. Leave the status and assignee at their defaults. Use the new ID in the commit title.
- **Existing ticket:** the user gives an ID.
- **No ticket:** commit without an ID.

Never create a ticket without an answer. Do not ask again in the same session for commits the user already waived.

### 3. Write Commit Message

Compose the message with the repo's `commit-message` skill:

- Repo has `.claude/skills/commit-message/SKILL.md`: read it and follow it. It takes precedence.
- Otherwise: follow the global `commit-message` skill.

Use the ticket ID from step 2 or the answer to step 2b. The skill derives the ID the same way. Both keep the title within 50 characters, ID included.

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
