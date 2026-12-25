# Repo Setup Templates

Copy each block verbatim. Fill only the `[placeholders]`. Do not reword, reorder or add lines.

## Contents

- Preface
- Narration
- Board
- Component descriptions
- Prompts
- Yes to all remaining
- Result line
- Summary

## Preface

Print before the first narration line.

```
repo-setup: sets up a git repository for Claude Code. Includes:
- CLAUDE.md and Claude Code settings
- .gitignore
- Docs folder
- Coding standards
- Git workflow section
- Commit-message skill
- Agent skills config
- OpenSpec

What it can create:
CLAUDE.md
GLOSSARY.md
.claude/
  settings.json
  skills/
    commit-message/
.gitignore
docs/
  adr/
  CONTRIBUTING.md
  standards/
openspec/

It shows a status board, then asks about each component that needs work, one at a time.
Nothing is written until you answer Yes. You can stop at any point.
```

## Narration

Print one line before each phase. N is always 4.

```
[1/4] Scan: reading the repo to see what already exists.
[2/4] Board: showing the status of each component.
[3/4] Walk: asking about each component that needs work.
[4/4] Summary: listing what changed and what needs you.
```

Skip a phase with nothing to do: `[n/4] [phase]: skipped, [reason].`

## Board

Print after Scan. One row per component, in this order: `CLAUDE.md`, `.claude/`, `.gitignore`, `docs layout`, `standards`, `git workflow`, `commit-message skill`, `agent skills`, `OpenSpec`. Groups: Setup is the first three, Docs is `docs layout`, `standards`, `git workflow` and `agent skills`, Skills is `commit-message skill`, Add-ons is `OpenSpec`.

```
| Group | Component | Status | Detail |
|-------|-----------|--------|--------|
| [Setup or Docs or Skills or Add-ons] | [component] | [✓ ok | ○ not installed | ! misconfigured | – not applicable] | [detail] |

Rules and references are checked by /repo-context-audit.
```

Status text maps from `scripts/component-status.sh`: `ok` is `✓ ok`, `absent` is `○ not installed`, `misconfigured` is `! misconfigured`, `n/a` is `– not applicable`.

## Component descriptions

Use these sentences, one per component, in every prompt.

| Component | Description |
|-----------|-------------|
| CLAUDE.md | CLAUDE.md is the file Claude reads first in every session: your commands, layout and conventions. |
| .claude/ | The .claude/ folder holds the project's Claude permissions, such as denying reads of secrets. |
| .gitignore | .gitignore keeps secrets and local files out of git. |
| docs layout | The docs layout adds docs/adr/ for decisions, a contributing guide and a root GLOSSARY.md for your domain terms. |
| standards | The standards folder holds coding conventions for your languages, copied from templates you pick, so Claude and you follow the same rules. |
| git workflow | The git workflow section in CLAUDE.md states how this repo integrates changes, so interactive and daemon agents follow the same rules you do. |
| commit-message skill | The commit-message skill writes commit messages in the Why and This commit format, and puts the ticket ID on the title when the repo tracks tickets. |
| agent skills | The agent skills config tells the engineering skills where your issue tracker, triage labels and domain docs live. |
| OpenSpec | OpenSpec tracks proposed changes as spec files in your repo. Its skills install once per machine. |

## Prompts

One `AskUserQuestion` per component, header `[component]`. The question depends on the status. OpenSpec appends `Recommend, [reason].` or `Skip, [reason].` to the question.

| Status | Question |
|--------|----------|
| `○ not installed` | `[description] Add it?` |
| `! misconfigured` | `[description] It is misconfigured: [detail]. Fix it?` |

Options, in this order:

| Label | Description |
|-------|-------------|
| Yes | [Add or Fix] this component. |
| No | Skip it. |
| Yes to all remaining | [Add or Fix] this and every remaining component that is not installed or misconfigured. |

## Yes to all remaining

Print before applying, one line per remaining row:

```
Applying to the remaining components:
- [component]: [Add | Fix]
```

## Result line

Print after each applied component.

```
✓ [component]: [what was done]
```

## Summary

```
# Repo Setup Complete

| File | Status | Note |
|------|--------|------|
| [path] | [created | updated | kept | skipped] | [one phrase] |

**Needs your attention:**
- [file or decision the user must act on]

**Next steps:**
- [step]
- To check the content quality of CLAUDE.md, rules and references, run `/repo-context-audit`.

Review the generated files now, then update them after a repeated mistake.
```

List each declined or skipped component with its command under `Needs your attention`. A missing CLI prints its install and init commands there. When `agent skills` was applied, `Next steps` lists `/setup-matt-pocock-skills`.
