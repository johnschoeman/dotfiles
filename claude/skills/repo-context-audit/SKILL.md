---
name: repo-context-audit
description: Audit the content quality of what Claude reads in a repo — CLAUDE.md, directory READMEs, .claude/rules and .claude/references. Reports Problems, Gaps and Suggestions with a fix for each. Use when reviewing a repo's Claude context or checking CLAUDE.md size or quality.
disable-model-invocation: true
---

Audit the content quality of a repo's Claude-facing context. Report findings only. Write nothing.

Standards and checks: [REFERENCE.md](REFERENCE.md).

## Process

Output blocks: [TEMPLATE.md](TEMPLATE.md). Print the preface first, then one narration line before each of the four phases.

1. **Measure.** Run `scripts/measure-context.sh` from the repo root. A line starting with `Area` is a board row. Every other line is `group<TAB>file<TAB>message<TAB>fix`. Keep every finding. Do not re-derive these facts. Read no other file in this phase.
2. **Board.** Print the [board](TEMPLATE.md#board) from the `Area` lines.
3. **Review.** Ask the [review prompt](TEMPLATE.md#review-prompt). For each area picked, read its files and apply the checks in [REFERENCE.md](REFERENCE.md): [CLAUDE.md](REFERENCE.md#claudemd-checks), [READMEs](REFERENCE.md#readme-and-progressive-disclosure-checks), [rules and references](REFERENCE.md#rules-and-references-checks). Quote the text that triggers each finding. Read no file of an area the user did not pick. On Skip, or with no pick, print the narration line as skipped.
4. **Report.** Sort findings into Problems, Gaps and Suggestions. Write each as `<file:line> <what is wrong> → <fix>`. Rank the [Fix first](REFERENCE.md#fix-first-order) list. Print the [report](TEMPLATE.md#report) with the board recounted from all findings.

## Health

Print the `Health:` line at the top of the report.

| Health | Rule |
|--------|------|
| broken | Any Problem exists |
| needs work | Only Gaps or Suggestions exist |
| good | No findings |

## Out of Scope

- Writing or editing any file.
- A fix walk. The report names each fix and the user applies it.
- Scaffolding `.claude/` or `docs/`. Use `repo-setup`.
- Checking `.claude/` infrastructure: the folder, `settings.json`, hooks, `.gitignore`, docs and add-ons. `repo-setup` owns it.

This skill owns presence and quality for `CLAUDE.md`, READMEs, `.claude/rules/` and `.claude/references/`. A missing `CLAUDE.md` is a Gap. Its fix names the template in the `repo-setup` skill. A missing rules or references file is not a finding. An empty one is a Gap. This skill never creates files.
