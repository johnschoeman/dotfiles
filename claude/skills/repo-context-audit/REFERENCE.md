# Repo Context Audit — Reference

## Contents

- Quality Standards
- CLAUDE.md Checks
- README and Progressive Disclosure Checks
- Rules and References Checks
- Severity Groups
- Fix First Order
- Finding Format

## Quality Standards

**Sizing target:** CLAUDE.md MUST stay under 200 lines (~1,500 tokens). Cut any line whose removal would not cause a mistake.

**80/20 rule:** 80% work description (audience, constraints, standards), 20% behavioral guidance. Rebalance a CLAUDE.md that is mostly personality rules.

**What belongs in CLAUDE.md:**

| Include | Put elsewhere |
|---------|---------------|
| Build/test/lint commands | Exhaustive API references (`.claude/references/`) |
| Constraints ("use Zustand, not Redux") | Standard conventions Claude already knows |
| Key architecture decisions | Verbose explanations (link to README) |
| Non-obvious gotchas with "why" | Session-specific state |
| Routing table (task → directory) | Content duplicated from README.md |

**Enforcement hierarchy:** Linters > hooks > CLAUDE.md. Only put rules in CLAUDE.md that require LLM judgment. If a linter or hook can enforce it, don't spend context tokens on it.

**Conciseness principles:**

- Link, don't inline: "Read `docs/api-patterns.md` when adding a new endpoint".
- Start minimal: Key Commands plus a few hard rules. Add a rule only after Claude makes a specific mistake.
- Delete template sections that don't apply.

## CLAUDE.md Checks

Core sections in both templates: Overview, Key Commands, Verification, Key Directories, Behavioral Rules, Conventions, Gotchas, Git Workflow. Full-template sections, only when complexity warrants: Architecture, Where to Look, Common Tasks.

Flag each of these:

- Over the sizing target (the script reports it). Group: Problems. Fix: prune or move detail to `.claude/references/`.
- A missing core section. Group: Gaps.
- Content that duplicates `README.md`. Fix: remove it and link.
- A mostly behavioral or personality file. Fix: add work description.
- Stale content: a directory map or command that no longer matches the repo.
- Generic content Claude already knows.
- Soft language ("consider using", "try to") where a directive fits ("ALWAYS use", "NEVER do").
- A rule a linter or hook could enforce.
- An unfilled template placeholder (Conventions, Gotchas).

## README and Progressive Disclosure Checks

- A directory with tracked files and no `README.md` (the script reports it).
- A relative link that does not resolve (the script reports it).
- A README that restates what the code or `CLAUDE.md` already says. Fix: link to the source.
- A long section inlined where a link to a reference file fits.
- A `CLAUDE.md` Where to Look table that omits a top-level directory.
- A README that does not list its children, in a directory that has several.

## Rules and References Checks

- An empty file in `.claude/rules/` or `.claude/references/` (the script reports it). Fix: fill it in or delete it.
- A rules file longer than about 100 lines (a heuristic, not a limit). Fix: split by topic or add `paths` frontmatter.
- A rules file that applies to one area of the repo and has no `paths` frontmatter. Fix: scope it.
- Two rules files that state the same rule.
- A reference file that `CLAUDE.md` never links.
- A rule that contradicts `CLAUDE.md`.

Scoped rules load only when Claude works on matching paths. Example:

```markdown
# .claude/rules/api-standards.md
---
paths:
  - "src/api/**/*.ts"
---

- All endpoints MUST include Zod input validation
- Use AppError format for error responses
```

## Severity Groups

| Group | Holds |
|-------|-------|
| Problems | CLAUDE.md over the sizing target, broken links, rules that contradict `CLAUDE.md` |
| Gaps | Missing core sections, missing `CLAUDE.md`, empty rules and references files |
| Suggestions | Missing READMEs, soft language, duplication, scoping, stale or generic content |

## Fix First Order

List the top 3 findings. Rank by this order, then keep the order the findings were found in:

1. Problems
2. A missing `CLAUDE.md`
3. Other Gaps
4. Suggestions

List all findings when there are fewer than 3.

## Finding Format

`<file:line> <what is wrong> → <fix>`. Use `file` alone when no line applies. A judgment finding quotes the triggering text and gives its line. The script gives the line for a broken link.
