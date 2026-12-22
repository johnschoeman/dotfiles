# OpenSpec Spec Standard

Rules for writing and maintaining behavior specs under `openspec/specs/`, so agents can build against them and validate against them.

## Definition

| A spec is | A spec is not |
| --- | --- |
| A durable, normative statement of current behavior for one capability | A task list, work plan or migration plan |
| Read by agents to build and validate behavior | A design doc or an ADR |
| Updated in the same change as the behavior it describes | A how-to or README |

## Folder Structure

| Rule | Detail |
| --- | --- |
| Path | `openspec/specs/<capability>/spec.md`. A domain level is allowed: `openspec/specs/<domain>/<capability>/spec.md` |
| Depth | At most 2 levels under `openspec/specs/` |
| Naming | Name a capability for a durable behavior, never for a change or ticket. No `add-`, `fix-` or `new-` |
| Filenames | Lowercase and hyphenated directories. The spec file is always `spec.md` |
| Size | Split a spec past about 15 requirements |
| Merge | Merge two specs that govern the same files and change together |
| Indexes | A `README.md` at `openspec/specs/` and in each domain lists every child with a one-line summary. Every link resolves |

## Body Format

| Section | Required | Detail |
| --- | --- | --- |
| `# <capability-path> Specification` | Yes | The path relative to `openspec/specs/` |
| `## Purpose` | Yes | One short paragraph: what the capability does and for whom |
| `## Requirements` | Yes | One `### Requirement: <Name>` block per requirement |
| `## Out of Scope` | No | Bullets naming adjacent behavior the spec does not cover |

Requirement rules:

- State one behavior per requirement, using SHALL. Keep it to 500 characters or fewer. Put detail in scenarios.
- Give each requirement at least one `#### Scenario: <Name>`.
- Write scenario steps as bullets with bold **WHEN**, **THEN** and **AND**.
- Make every scenario checkable against the system without interpretation.
- Describe what the system does now.

```markdown
# commands/archive Specification

## Purpose

Moves a completed change into the archive and merges its deltas into the specs.

## Requirements

### Requirement: Task Completion Check

The command SHALL verify task completion before archiving.

#### Scenario: Incomplete tasks found

- **WHEN** a change has incomplete tasks
- **THEN** the command lists them
- **AND** prompts for confirmation, defaulting to "No"
```

## Content Rules

| Banned | Detail |
| --- | --- |
| Task or checklist state | No `- [ ]` or `- [x]` items |
| Plans | No phases, milestones, rollout or migration steps |
| In-flight language | No "currently", "will be", "planned", "soon", "temporary" |
| Dates and status | No dates, ticket status or "as of" claims |
| Rationale | No "why we decided". Link an ADR or design doc from Purpose |
| Filler | No restated titles, marketing adjectives, hedging or summaries |
| Duplication | State each behavior once |
| Implementation detail | Name interfaces and observable behavior, not internal code structure |

## Maintenance

- Update the spec in the same change as the behavior it governs, or state "no spec impact".
- Edit main specs through an OpenSpec change that carries delta specs. Edit a main spec directly only to fix its Purpose.
- Remove a capability through an OpenSpec change. Do not delete spec files directly.

## Rules

- When a spec and the implementation disagree, treat it as a defect. Fix whichever is wrong.
- Put plans, tasks and in-progress migrations somewhere else. Not in a spec.
- When a capability fits two domains, pick the one where a reader looks first. Do not duplicate it.
- When a requirement cannot be written as a testable scenario, rewrite it or drop it.

## Exclusions

- Design documents and decision records.
- Archived changes.
