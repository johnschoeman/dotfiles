# CLAUDE.md Simple Template

````markdown
# CLAUDE.md

## Overview

[What this repo does in 1-2 sentences]

## Key Commands

- `[install]` - Install dependencies
- `[dev]` - Run locally
- `[test]` - Run tests
- `[build]` - Build for production

## Verification

After code changes, run: `[test]` then `[lint]`

## Key Directories

- `src/` - [Description]
- `tests/` - [Description]
- `config/` - [Description]

## Behavioral Rules

- **Think before coding** — state assumptions explicitly. If multiple approaches exist, present them — don't pick silently. If something is unclear, stop and ask.
- **Simplicity first** — NEVER add features beyond what was asked. No abstractions for single-use code. No speculative "flexibility." If you write 200 lines and it could be 50, rewrite it.
- **Surgical changes** — touch only what you must. Don't "improve" adjacent code, comments, or formatting. Match existing style. If your changes create unused imports/variables, remove those — but don't remove pre-existing dead code.
- **Goal-driven execution** — frame tasks as verifiable success criteria. "Add validation" → "Write tests for invalid inputs, then make them pass." Loop against criteria until verified.

## Conventions

<!-- Use directive language: MUST, NEVER, ALWAYS. Vague preferences are less useful than direct instructions. -->
<!-- Only add rules that require LLM judgment — if a linter or hook enforces it, don't repeat it here. -->
- [e.g., ALWAYS use server components unless the component needs useState or event handlers]
- [e.g., NEVER import from `src/legacy/` — use `src/core/` equivalents]

<!-- Link, don't inline: for deeper context, use patterns like -->
<!-- "Read `docs/api-patterns.md` when adding a new endpoint" -->

## Gotchas

- [1-2 things that trip people up — include "why" for non-obvious decisions]

## Git Workflow

<!-- Keep every label. Fill each value. Global git safety rules live in ~/.claude/CLAUDE.md. -->
- **Integration:** [PR against the default branch with CI | direct to the default branch]
- **Merges:** [who merges]
- **Branches:** [naming rule, or "none"]
- **Authority:** [interactive sessions commit and push unprompted | only when asked]
- **Tickets:** [required | suggest | none]
- **Commits:** [message format]
- **Daemon:** [link to the platform's daemon workflow | none]

```mermaid
flowchart LR
  subgraph Interactive
    i1[branch] --> i2[commit] --> i3[push] --> i4[PR or merge]
  end
  subgraph Daemon
    d1[ticket] --> d2[branch] --> d3[commit] --> d4[PR] --> d5[owner merges]
  end
```
<!-- Edit the diagram steps to match this repo. -->

<!-- Start minimal, grow organically. Add rules only when Claude makes a specific mistake. -->
<!-- Review quarterly — remove stale rules, offload detail to .claude/references/. -->
````
