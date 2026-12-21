# SDD Format Guide

Tone and syntax rules for filling in `TEMPLATE.md`. `TEMPLATE.md` defines the structure. This guide defines how to write each section well.

## Contents

- Goals
- Design
- Design Principles
- Alternatives considered
- Diagrams
- Component Details
- Data Flow
- Safety and Error Handling
- Testing
- General conventions

## Goals

A short bullet list. Each bullet states one outcome the system must achieve, specific enough to check the design against. Put problem history and the change narrative in the requirements doc that Related links.

Good: "Run AI agent PR review in CI for every repo."
Bad: "Improve the review process." Not checkable.

## Design

An overview of the intended system. Write in the present tense about the system as designed ("The API publishes `OrderUpdated`"), not as a change from today ("we will change the API to..."). Start with a short orienting paragraph or the Architecture list, then the detail sections.

## Design Principles

The highest-value addition worth getting right. A named principle, stated as a heading or bold lead-in, followed by concrete rationale tied to existing codebase precedent, not generic best-practice language.

Good:

> **Reuse the existing job queue, extend rather than replace.** The scheduler owns job state and workers own execution state in this codebase. The new service renders state and never becomes a second source of truth.

Bad (avoid): "We should follow separation of concerns and avoid duplicating state." Generic, ungrounded, tells the reader nothing they could not have guessed.

Also good for stating an ownership or boundary rule with justification:

> Machine-local behavior lives in `config.yml`. Per-release behavior arrives with the release itself, since it is a property of the release, not of the machine.

## Alternatives considered

Put a significant decision and its alternatives in an ADR (`adr-write`) and link it under "Related decisions". Use inline alternatives only for small decisions that do not merit an ADR.

State the decision in the heading, so a reader scanning headings can tell what was chosen:

```
### Alternative 1: Render on the server - We will go with this alternative
### Alternative 2: Render on the client
```

Follow each with a short Pros/Cons table:

| Pros | Cons |
| --- | --- |
| <upside> | <downside> |

Place the alternative where the decision it informed lives, under "Design". Do not use a separate appendix.

## Diagrams

Prefer a real mermaid diagram over a placeholder whenever a multi-step interaction is central to the design. A sequence diagram with `alt`/`else` branches can carry a multi-phase flow in one diagram.

````
```mermaid
sequenceDiagram
    participant Client
    participant UpdateService
    participant Registry
    Client->>UpdateService: check_for_update()
    alt update available
        UpdateService->>Client: prompt_user()
    else no update
        UpdateService-->>Client: no-op
    end
```
````

Fall back to `[Diagram: <what it would show>]` only when the interaction is too uncertain to render yet.

## Component Details

Per affected component: a short **Responsibilities** list, then a **Key Operations** list naming actual function or RPC names where known (for example `should_emit_prompt()`, `on_defer_update()`). Real symbols tie the design to the implementation and make it easy to verify later.

## Data Flow

A numbered, step-by-step narrative, distinct from a diagram. The diagram shows the protocol shape. The data flow walks the reader through what happens in order. Include both for a non-trivial multi-step design. They carry different information.

## Safety and Error Handling

Name the specific condition, then the specific handling:

> Deferral count is per-update. Superseding a pending update resets the counter, since a new update is being deferred, not a continuation of the old one.

For anything touching a safety-critical or high-cost path, state what does not change:

> No change to the existing payment path. This feature does not touch that code.

## Testing

A flat bulleted list. One bullet per test layer or component: unit, integration, manual validation.

## General conventions

- Put real code artifacts (schemas, interface definitions, payload examples) inline as fenced code blocks under "Design" wherever they clarify the design better than prose.
- Prefer terse, direct engineering prose over explainer tone. The reader already has the domain context.
- Blank metadata fields (owner, estimate) are normal at draft stage. Do not treat an empty optional field as blocking.
