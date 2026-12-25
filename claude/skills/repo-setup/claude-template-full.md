# CLAUDE.md Full Template

````markdown
# CLAUDE.md

## Overview

[What this repo does in 1-2 sentences.]

## Key Commands

```bash
[install]     # Install dependencies
[dev]         # Run locally
[test]        # Run tests
[build]       # Build for production
[lint]        # Lint / format
```

## Verification

After code changes, run:

```bash
[test]        # Run tests
[lint]        # Lint / format
[build]       # Verify build passes
```

## Key Directories

| Path | Purpose |
|------|---------|
| `src/` | [Description] |
| `tests/` | [Description] |
| `config/` | [Description] |

## Architecture

[Brief description — what type of app/service, key technologies.]

<!-- For detailed architecture docs, link instead of inlining: -->
<!-- "Read `.claude/references/architecture.md` for component diagrams and data flow." -->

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
- [e.g., MUST include `why` in error messages — "Failed to parse config: missing 'port' key"]
- [Naming conventions]
- [File organization patterns]
- [Error handling approach]

<!-- Link, don't inline: for deeper context, use patterns like -->
<!-- "Read `docs/api-patterns.md` when adding a new endpoint" -->
<!-- "Read `.claude/references/stack.md` for library versions and constraints" -->

## Where to Look

<!-- Map task types to directories and reference docs so Claude navigates without guessing -->
- [e.g., API changes → `src/api/`, read `docs/api-patterns.md` for conventions]
- [e.g., Frontend → `src/components/`, follow patterns in `src/components/Button/`]
- [e.g., Tests → run `pnpm test`, co-locate with source files]

## Common Tasks

### Adding a new [endpoint/feature/component]

1. [Step 1]
2. [Step 2]
3. [Step 3]

## Gotchas

- [Non-obvious things that trip people up — include "why" for decisions that seem wrong]
- [Legacy decisions with reasons — e.g., "Zustand not Redux (bundle size)"]
- [Areas of technical debt to be aware of]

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
<!-- Review monthly — remove stale rules, offload detail to .claude/references/. -->
````
