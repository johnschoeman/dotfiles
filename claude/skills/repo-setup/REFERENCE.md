# Repo Setup Reference

## Contents

- Components and Statuses
- Standard Layout
- Docs Layout Steps
- CLAUDE.md Generation
- Git Workflow
- Agent Skills
- OpenSpec
- Gitignore Entries

## Components and Statuses

A **component** is a unit `repo-setup` can set up. `scripts/component-status.sh` prints one `Component` line per component, in board order.

| Component | Kind |
|-----------|------|
| `CLAUDE.md` | Core |
| `.claude/` | Core |
| `.gitignore` | Core |
| `docs layout` | Core |
| `agent skills` | Core |
| `OpenSpec` | Add-on |

The one-sentence description of each component is in [TEMPLATE.md](TEMPLATE.md#component-descriptions).

| Status | Script value | Meaning |
|--------|--------------|---------|
| `✓ ok` | `ok` | Present and healthy |
| `○ not installed` | `absent` | Missing |
| `! misconfigured` | `misconfigured` | Present but broken or partial: invalid JSON, missing entries or files |
| `– not applicable` | `n/a` | Does not apply here: another spec tool detected |

`ok` for `CLAUDE.md` means the file exists. Content quality comes from `repo-context-audit`. `ok` for OpenSpec requires the `openspec-*` skills and does not run `openspec validate --specs`. When `openspec/` exists, run it and list a failure under `Needs your attention`.

## Standard Layout

```
project/
├── CLAUDE.md          # Always-loaded context
├── GLOSSARY.md        # Domain terms
├── .claude/
│   └── settings.json  # Permissions
└── docs/
    ├── adr/           # Architecture decision records
    ├── agents/        # Written by /setup-matt-pocock-skills
    └── CONTRIBUTING.md
```

Commit `.claude/` to git. It is project infrastructure, not personal config. Global rules live in `~/.claude/` and are not repeated here.

Treat Bash `deny` rules as guardrails, not a security boundary. They match command text only and miss `bash -c`, full paths and reordered flags.

## Docs Layout Steps

Run for the `docs layout` component when the user says Yes to it, or to all remaining. Step 1 only reads. The rest write.

1. Check which of `docs/adr/` exists. `scripts/check-structure.sh` reports it as an `Info` line.
2. Create `docs/adr/` when absent. Give it a one-line `README.md` naming its purpose, so Git tracks it.
3. Create `GLOSSARY.md` at the repo root from [templates/docs/GLOSSARY.md](templates/docs/GLOSSARY.md) only when neither `GLOSSARY.md` nor `GLOSSARY-MAP.md` exists. Fill the project name and one-line purpose from the codebase analysis.
4. Check for a contributing guide at `docs/CONTRIBUTING.md`, `CONTRIBUTING.md` or `.github/CONTRIBUTING.md`. Skip when any exists. Otherwise copy [templates/docs/CONTRIBUTING.md](templates/docs/CONTRIBUTING.md) to `docs/CONTRIBUTING.md` and fill setup, test and lint commands from the codebase analysis. Leave a placeholder for anything not found. Never move an existing guide.
5. NEVER edit, move or delete existing content. Never overwrite.

## CLAUDE.md Generation

Generate `CLAUDE.md` at the project root from the selected template. Standard sections:

- **Overview**: what the repo does
- **Key Commands**: build, test, lint, dev server
- **Verification**: commands to run after code changes
- **Key Directories**: top-level layout with purpose
- **Architecture**: only if complexity warrants it
- **Behavioral Rules**: think before coding, simplicity, surgical changes, goal-driven execution
- **Conventions**: patterns, naming, file organization, coding guidelines
- **Where to Look**: routing table mapping task types to directories
- **Common Tasks**: how to add a feature, endpoint or component, if the codebase has a repeatable pattern
- **Gotchas**: non-obvious things that cause mistakes
- **Git Workflow**: the default block in [Git Workflow](#git-workflow)

Skip sections that are not meaningful for the repo. Skip a Behavioral Rule that `~/.claude/CLAUDE.md` already states.

Capture coding guidelines as directives in Conventions: "Always use X", "Never do Y", "Prefer X over Y".

## Git Workflow

Add this block to `CLAUDE.md` unless the repo has a different workflow:

````markdown
## Git Workflow

Commit only when the user asks. Use the `/commit` skill.

Run `git push`, `checkout`, `merge` and `rebase` only when the user asks.

**Never:** Amend, reset or force-push without an explicit request.
````

## Agent Skills

The `agent skills` row is `ok` when `docs/agents/issue-tracker.md` exists and `CLAUDE.md` has an `## Agent skills` block. It is `misconfigured` when only one exists.

`/setup-matt-pocock-skills` writes both. The model cannot invoke it. Tell the user to run it.

## OpenSpec

| Row state | Meaning |
|-----------|---------|
| `✓ ok` | `openspec/` present and the `openspec-*` skills installed |
| `○ not installed` | No `openspec/` and no other spec tool. Recommend it |
| `! misconfigured` | `openspec/` present, the `openspec-propose` skill absent from `~/.claude/skills`, `~/.agents/skills`, `.claude/skills` and `.agents/skills`. Fix with the init command |
| `– not applicable` | Spec Kit, Kiro or Task Master detected. Name the tool in the board detail |

Init: run `command -v openspec`. When found, run `openspec init --tools claude --scope global` from the repo root and report the files created. When missing, print and continue:

```
openspec CLI not found. Install: npm install -g @fission-ai/openspec, then run: openspec init --tools claude --scope global
```

OpenSpec 2.x installs skills globally. Invoke them as `/openspec-propose`, `/openspec-apply-change` and `/openspec-archive-change`. A repo that sets `skillsScope: project` in `openspec/config.yaml` keeps the skills in the repo.

## Gitignore Entries

The repo root `.gitignore` must exist and contain:

- `.env` and `.env.*`. Required. Prevents credential leaks.
- `*.local.*`. Required.
- `secrets/` or `secrets/**`. Recommended. Flag when absent.
- Stack-specific entries, for example `node_modules/`, `dist/`, `*.pyc`. Flag obvious gaps.

A missing `.gitignore` is a security risk.
