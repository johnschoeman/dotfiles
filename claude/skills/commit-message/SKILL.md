---
name: commit-message
description: Compose a commit message from the current git state in the Why / This commit format, with the ticket ID on the title when the repo tracks tickets. Read-only, never stages or commits. Use when the user wants a commit message drafted, or as the composition step of the commit skill.
argument-hint: (optional) staged only | rewrite <ref>
---

# Commit Message

Compose a commit message from the current git state. Never stage or commit. Safe to run anytime.

A repo's own `.claude/skills/commit-message/SKILL.md` takes precedence over this skill. This copy is the fallback.

## Process

### 1. Determine Scope and Gather State

Read the request for the scope:

- **Working tree (default):** everything staged and modified.
- **Staged only:** the request says "just the staged changes". Use `git diff --staged` alone.
- **Rewrite a past commit:** the request asks to redo a commit's message. Use the ref the user names, defaulting to `HEAD`. Never amend or rebase.

Run in parallel:

```bash
git status
git diff --staged
git diff          # skip for staged only
git log --oneline -5
```

For a past commit, run `git show <ref>` and `git log --oneline -5`.

Stop and say so when the relevant diff is empty or the ref does not resolve.

### 2. Analyze

- Which files are modified, added or deleted?
- What is the nature of the change: feature, fix, refactor, docs?
- Why was it made? Infer from context.
- Which files should be excluded: unrelated edits, secrets?

### 3. Find the Ticket ID

Read `docs/agents/issue-tracker.md`.

- **Absent:** the repo has no task tracking. Skip this step. The title has no ID.
- **Present:** derive the ID in this order and use the first hit:
  1. The ticket ID convention in that doc, such as a line `Ticket IDs: T-<n>`. Apply it to the branch name and the request.
  2. The first match of `[A-Z][A-Z0-9]*-[0-9]+` in the branch name.
  3. An ID the user names in the request or the conversation.
- **Nothing found:** omit the ID. Never invent one. Never read `git log` for a prefix. Do not block the message.

### 4. Write the Message

```
<title>

Why:

<brief motivation>

This commit:

- <bullet per change>
- <only uncommitted changes, not already-committed work>
```

**Title:**
- Imperative mood, capitalized, no period, no type prefix.
- Start with the ticket ID and a space when step 3 found one: `T-59 Add dates to doodles page`.
- Stay within 50 characters, ID included. Count before writing.

**Body:**
- Explain why, not only what.
- Hard-wrap every line at 72 characters, bullets and the Why paragraph included.
- Omit file lists unless they add clarity.
- Never include secrets, credentials or environment files.
- Add no attribution trailer.

A trivial change (typo, one-line fix) gets a title only.

### 5. Output

Show the message in a fenced code block. Write it to a file only when the request asks, defaulting to `commit-msg.txt` in the repo root.

## Out of Scope

- Staging, committing, amending or rebasing. Use `commit`.
- Creating tickets. `commit` owns the ticket check.
