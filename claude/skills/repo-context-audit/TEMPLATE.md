# Repo Context Audit Templates

Copy each block verbatim. Fill only the `[placeholders]`. Do not reword, reorder or add lines.

## Preface

Print before the first narration line.

```
repo-context-audit: checks the quality of what Claude reads in this repo. Checks:
- CLAUDE.md
- README.md files
- .claude/rules/
- .claude/references/

It shows a board from a fast scan, then reviews the areas you pick in depth.
It writes nothing. Each finding names its fix.
```

## Narration

Print one line before each phase. N is always 4.

```
[1/4] Measure: scanning files, links and sizes.
[2/4] Board: showing the status of each area.
[3/4] Review: reading the areas you picked.
[4/4] Report: listing findings and fixes.
```

Skip a phase with nothing to do: `[n/4] [phase]: skipped, [reason].`

## Board

Print after Measure. One row per `Area` line of `scripts/measure-context.sh`, in the order it prints them.

```
| Area | Status | Detail |
|------|--------|--------|
| [area] | [✓ ok | ! problems | ○ gaps | ~ suggestions] | [detail] |
```

Status text maps from the script: `ok` is `✓ ok`, `problems` is `! problems`, `gaps` is `○ gaps`, `suggestions` is `~ suggestions`. Until the Review runs, the detail counts script findings only.

## Review prompt

One multi-select `AskUserQuestion`, header `Review`, asked after the board.

Question: `Which areas should I review in depth? The review reads the files and takes longer.`

| Label | Description |
|-------|-------------|
| CLAUDE.md (Recommended) | Size, structure, duplication, soft language and stale content. |
| READMEs | Duplication, progressive disclosure and missing indexes. |
| Rules and references | Scoping, overlap, contradictions and unlinked references. |
| Skip review | Report the script findings only. |

## Report

```
# Repo Context Audit

**Health:** [good | needs work | broken] ([N] problems, [N] gaps, [N] suggestions)

| Area | Status | Detail |
|------|--------|--------|
| [area] | [status] | [detail] |

## Fix first

1. [file:line] [what is wrong] → [fix]

## Problems

- [file:line] [what is wrong] → [fix]

## Gaps

- [file] [what is missing] → [fix]

## Suggestions

- [file:line] [improvement] → [fix]

**Clean:** [checks that found nothing]

## Next steps

- To create a missing `CLAUDE.md`, run `/repo-setup`.
- Apply the fixes, then run `/repo-context-audit` again. The target is `Health: good`.

**Not checked:** [areas skipped in Review]. `repo-setup` checks the `.claude/` infrastructure.
```

Omit a group with no findings. Omit `Fix first` when there are no findings. Omit the skipped-areas sentence when Review ran on every area. Append the quoted trigger text to a judgment finding: `[file:line] [what is wrong]: "[quoted text]" → [fix]`.
