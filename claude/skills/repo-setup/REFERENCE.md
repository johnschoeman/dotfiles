# Repo Setup Reference

## Contents

- Components and Statuses
- Standard Layout
- Docs Layout Steps
- CLAUDE.md Generation
- Git Workflow
- Standards
- Commit-Message Skill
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
| `standards` | Core |
| `git workflow` | Core |
| `commit-message skill` | Core |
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
│   ├── settings.json  # Permissions
│   └── skills/
│       └── commit-message/  # Repo-owned copy of the global skill
└── docs/
    ├── adr/           # Architecture decision records
    ├── agents/        # Written by /setup-matt-pocock-skills
    ├── standards/     # Coding standards copied from templates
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
- **Git Workflow**: required, per [Git Workflow](#git-workflow)

Skip sections that are not meaningful for the repo. Skip a Behavioral Rule that `~/.claude/CLAUDE.md` already states.

Capture coding guidelines as directives in Conventions: "Always use X", "Never do Y", "Prefer X over Y".

## Git Workflow

Every repo's `CLAUDE.md` holds a `## Git Workflow` section. The global `~/.claude/CLAUDE.md` holds only the git safety floor. Do not repeat it. Ask the user for each field, written as `- **<Label>:** <value>`:

- **Integration:** PR against the default branch with CI, or direct to the default branch
- **Merges:** who merges
- **Branches:** the naming rule, or none
- **Authority:** whether interactive sessions commit and push unprompted, or only when asked
- **Tickets:** required, suggest or none, for interactive sessions
- **Commits:** the message format
- **Daemon:** a link to the platform's description of the daemon workflow, or none. State nothing else about daemons

Put values that apply to interactive sessions only in `CLAUDE.interactive.md` when the repo has one, and link to it from the field. The `git workflow` row is `ok` when the heading and all seven labels are present, `misconfigured` when a label is missing, and `absent` when there is no heading. The script does not judge the values. `repo-context-audit` checks them against the repo.

## Standards

The `standards` row is `ok` when `docs/standards/` holds at least one `*-standard.md` file and `CLAUDE.md` mentions `docs/standards`. It is `misconfigured` when standards exist and the pointer is missing. It is `absent` when no standard file exists.

Templates live in [templates/docs/standards/](templates/docs/standards/). The repo owns its copies. There is no sync, no footer and no re-pull.

| Template | File | Applies to |
|----------|------|------------|
| General code | `general-code-standard.md` | Every repo |
| Bash/shell | `bash-shell-coding-standard.md` | Shell scripts |
| Python | `python-coding-standard.md` | Python code |
| Markdown | `markdown-standard.md` | Docs, READMEs, skills, agent instructions |
| OpenSpec specs | `openspec-spec-standard.md` | Repos with `openspec/` |

### Standards Workflow

Run when the user says Yes to the `standards` row, or to all remaining.

1. Read the `std_*` signals from `scripts/component-status.sh`. They are file counts and an `openspec/` check.
2. Assign each template a verdict:

   | Template | Recommend | Optional |
   |----------|-----------|----------|
   | General code | Always | |
   | Bash/shell | `std_shell` is 1 or more | `std_shell` is 0 |
   | Python | `std_python` is 1 or more | `std_python` is 0 |
   | Markdown | `std_markdown` is 3 or more | Fewer than 3 |
   | OpenSpec specs | `std_openspec` is yes | `openspec/` absent |

3. Ask one multi-select `AskUserQuestion`. Show each template with its verdict and the signal behind it. Pre-select the Recommend rows only in the question text. Select nothing without the user's answer.
4. Create `docs/standards/` when absent.
5. Copy each approved template that is not already present. Never overwrite an existing file. Copy `README.md` once.
6. Add this line to `CLAUDE.md` when it has no `docs/standards` mention. Show the line and apply it on approval:

   ```
   Before writing or reviewing code, read the matching file in `docs/standards/`, then its addendum if present.
   ```

7. Name each detected language with no template, such as Nix, Rust or TypeScript, under `Next steps` as "no standard template". Create no placeholders.
8. Create an addendum only when the user asks. State its purpose: repo-specific rules and `## Overrides`.

Use a path reference in the pointer. Never use an `@` import.

## Commit-Message Skill

The repo's `.claude/skills/commit-message/SKILL.md` takes precedence over the global `commit-message` skill. The global `commit` skill reads the repo copy by path when it exists and falls back to the global skill otherwise.

Format: a title of 50 characters or fewer, then `Why:` and `This commit:` sections, wrapped at 72. When `docs/agents/issue-tracker.md` exists, the title starts with the ticket ID.

The `commit-message skill` row is `ok` when the repo copy exists and `absent` otherwise. There is no divergence check. Never overwrite an existing copy.

Ticket ID source, in order:

1. A ticket ID convention in `docs/agents/issue-tracker.md`, such as `Ticket IDs: T-<n>`.
2. A match of `[A-Z][A-Z0-9]*-[0-9]+` in the branch name.
3. An ID the user names.

When the board detail says the tracker doc has no Ticket ID line, add the line under `Needs your attention`. Do not edit that doc without approval.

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

Init: run `command -v openspec`. After a successful init, add this line to the repo's `CLAUDE.md` unless it is already there: `Create and delete directories under `openspec/` without asking.` When found, run `openspec init --tools claude --scope global` from the repo root and report the files created. When missing, print and continue:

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
