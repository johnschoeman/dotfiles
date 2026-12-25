---
name: repo-setup
description: Set up or audit Claude Code infrastructure for a project. Shows a status board of CLAUDE.md, .claude/, .gitignore, docs layout, coding standards, commit-message skill, agent skills config and OpenSpec, then asks about each component that needs work. Use when initializing a new project, saying "setup repo", or reviewing a project's Claude config.
disable-model-invocation: true
---

Set up Claude Code infrastructure, or check and extend an existing setup. Run `/repo-setup` from any project. The same flow serves a new repo and a populated one.

This skill owns the infrastructure: `CLAUDE.md` presence, `.claude/settings.json`, `.gitignore`, the docs layout, the coding standards, the git workflow section, the commit-message skill, the agent skills config and OpenSpec. Layout: [REFERENCE.md](REFERENCE.md#standard-layout). It checks that `CLAUDE.md` exists, not its quality. Quality of `CLAUDE.md`, READMEs, rules and references belongs to [repo-context-audit](../repo-context-audit/SKILL.md).

## Output

Every block the user sees is in [TEMPLATE.md](TEMPLATE.md). Copy each block verbatim and fill only its placeholders.

Print the preface first. Then print one narration line before each of the four phases. Do not narrate individual files. The summary lists them.

## Workflow

Scan and Board are read-only.

### Scan

Scan in one turn. Issue these calls together:
- One Bash call that runs `scripts/component-status.sh` and `scripts/check-structure.sh` in sequence. Keep every output line. `component-status.sh` prints the `Signal` lines of `detect-signals.sh` after its `Component` lines, so do not run `detect-signals.sh` again.
- Read `~/.claude/CLAUDE.md` to check which behavior rules already apply globally.

Do not analyze the codebase in Scan. Analysis runs in the Walk, only when `CLAUDE.md` is being written.

### Board

Print the [board](TEMPLATE.md#board): one row per `Component` line of `scripts/component-status.sh`.

When every row is `✓ ok` or `– not applicable`, say so and skip to the Summary.

### Walk

Go through the board rows in order. Skip a row that is `✓ ok` or `– not applicable`. For each other row, ask the [prompt](TEMPLATE.md#prompts) for its status.

| Status | Prompt | On Yes |
|--------|--------|--------|
| `○ not installed` | Add it? | Add the component and print its [result line](TEMPLATE.md#result-line) |
| `! misconfigured` | Fix it? | Fix the problem in place and print the result line |

On No, record the row as skipped.

**Yes to all remaining.** Offered on every row. Print the [list](TEMPLATE.md#yes-to-all-remaining), then apply each remaining row with its own action. Do not ask again.

Write nothing, and run no init command, before a Yes on that row or a Yes to all remaining that listed it.

**Component actions:**

| Component | Source | Action |
|-----------|--------|--------|
| `CLAUDE.md` | [Simple](claude-template-simple.md) or [Full](claude-template-full.md), by the `template` signal | Generate from the template. Sections: [REFERENCE.md](REFERENCE.md#claudemd-generation). Leave unfilled placeholders and list them under `Needs your attention`. Name the template and its reason in the result line |
| `.claude/` | [settings](templates/.claude/settings.json) | Copy `settings.json` when absent. Fix invalid JSON in place. Never overwrite a valid file |
| `.gitignore` | [REFERENCE.md](REFERENCE.md#gitignore-entries) | Create it or append the missing entries |
| `docs layout` | [REFERENCE.md](REFERENCE.md#docs-layout-steps), templates in [templates/docs/](templates/docs/) | Create the absent items: `docs/adr/`, the contributing guide, `GLOSSARY.md` at the repo root. NEVER edit, move or delete existing content |
| `standards` | [REFERENCE.md](REFERENCE.md#standards), templates in [templates/docs/standards/](templates/docs/standards/) | Run the [standards workflow](REFERENCE.md#standards-workflow): detect, propose, copy approved templates, add the `CLAUDE.md` pointer |
| `git workflow` | [REFERENCE.md](REFERENCE.md#git-workflow) | Ask the user for each field. Write or complete the `## Git Workflow` section of `CLAUDE.md` from the template block. Keep existing values. Never overwrite a filled field |
| `commit-message skill` | [REFERENCE.md](REFERENCE.md#commit-message-skill) | Copy `../commit-message/SKILL.md` to `.claude/skills/commit-message/SKILL.md` when absent. Never overwrite. The repo owns the copy afterwards |
| `agent skills` | [REFERENCE.md](REFERENCE.md#agent-skills) | Skills with `disable-model-invocation` cannot be invoked from here. List `/setup-matt-pocock-skills` under `Next steps` and mark the row done |
| `OpenSpec` | [REFERENCE.md](REFERENCE.md#openspec) | Run the OpenSpec init |

Analyze the codebase before writing `CLAUDE.md`, the contributing guide or choosing standards: language, frameworks, build, test and lint commands, directory structure and `git log --oneline -20`.

After the last row, run `scripts/component-status.sh` again. List each row that was applied and is still not `✓ ok` under `Needs your attention`.

Never run `git add` or `git commit`.

### Summary

Print the [summary](TEMPLATE.md#summary). List every file written or kept. End with the line the template gives.

## Success Criteria

- The preface printed, and each phase printed its `[n/4]` line
- No file was written before a Yes
- Each applied component reads `✓ ok` in the final rescan, or is listed under `Needs your attention`
- `.gitignore` contains the entries in [REFERENCE.md](REFERENCE.md#gitignore-entries) when that row was applied
- `openspec/` exists only when the user said Yes to OpenSpec, or to all remaining. A missing CLI yields printed install and init commands
- The summary table lists every file with its status, followed by `Needs your attention` and `Next steps`

## Out of Scope

- Propagating template updates to repos that already ran setup
- Committing generated files
- Creating, editing, or moving individual specs
- Judging the content quality of `CLAUDE.md`, READMEs, rules or references. `repo-context-audit` owns it
- Configuring the issue tracker. `/setup-matt-pocock-skills` owns it
- Rendering a custom interface. The board and prompts use text and `AskUserQuestion` only
