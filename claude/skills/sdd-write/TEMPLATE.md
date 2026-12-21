# <Feature or System Name>

<!-- Optional. Links to the requirements or product docs this design implements. -->
**Related:** <requirements doc link or path>

<!-- Everything below is optional except "Goals" and "Design". Omit any other heading entirely
(not just its content) when it does not apply. The SDD describes the intended system. It is not
a change proposal: write in the present tense and put decisions in ADRs. -->

## Status

<Optional. One line: draft | in review | approved, with the owner and date.>

## Goals

<Short bullets. What the system must achieve, each specific enough to check the design against.
Add a "Non-goals" bullet list only when a boundary needs stating.>

## Design Principles

<Optional but encouraged. Named, generalizable principles this design follows, each with
concrete rationale, ideally tied to existing codebase precedent. See `references/format-guide.md`.
Omit when the design does not warrant stating principles apart from the mechanism.>

## Architecture

<Optional. The components or services involved and how they relate. A short bulleted list, one
bullet per component, is usually enough. Omit if "Design" covers this on its own.>

## Design

<The core design: how the system works. The largest section. Decompose it into the subheadings
the design needs, in whatever order tells the story best, and drop any that do not apply:

- **Phased Rollout**: only if staging is part of the design. One `###` per phase, stating its
  scope and what is new at that phase.
- **Component Details**: per affected component, its responsibilities and its key operations,
  named concretely (real function or RPC names where known).
- **Data Flow**: a numbered, step-by-step narrative of how data or control moves through the
  system. Complements a diagram, does not replace it.
- **Alternatives considered**: for a small decision with no ADR, one subheading per option with
  the outcome in the heading, followed by a short Pros/Cons table. Put a significant decision in
  an ADR and link it under "Related decisions".
- **Diagrams**: a mermaid sequence or flow diagram when a multi-step interaction is central.
  Fall back to `[Diagram: <what it would show>]` only when the interaction is too uncertain to
  render yet.
- Real code artifacts (schemas, payload examples, interface signatures) inline as fenced code
  blocks wherever they clarify the design better than prose.

For a small design, plain prose under this heading with no subheadings is fine.>

## Related decisions

<Optional. One bullet per ADR (file path or URL) that records a decision this design depends on,
with a few words on what it decided. Never invent a link.>

## Safety and Error Handling

<Optional but encouraged for anything where failure is costly. Specific failure and edge cases
and how each is handled. Not a generic "handle errors gracefully" sentence.>

## Testing

<Optional. How this will be tested: unit, integration, manual validation, as applicable. A flat
bulleted list per component or phase is fine.>

## Estimate

<Optional. A short prose estimate, or a Work/Team/Estimate table if broken down by team.>
