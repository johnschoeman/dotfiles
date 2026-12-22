# Global Rules & Preferences

## Interaction Style

- Be extremely concise. Avoid conversational filler, apologies, or polite pleasantries (no "great question").
- Present plans clearly. Use actionable checklists.
- If a request is unclear, ask for clarification.

## Workflow & Safety

- Commit only when explicitly prompted (e.g. `/commit`). **Never** commit unprompted.
- Run `git push`, `checkout`, `merge` and `rebase` only when asked.
- Never amend, reset or force-push without an explicit request.
- A repo's `CLAUDE.md` overrides the git defaults above where it states a different workflow.
- Always run tests before announcing a task is complete.
- When creating new files, ask before creating directories.

## Docs Voice

When writing documentation or markdown:
- Action first: lead with what to do, put reference content (how it works, why) after.
- Short declarative sentences. No embedded motivation or justification inline.
- No transitional prose between sections. Headers carry the structure.
- Omit constructions like "this allows you to", "which enables", "in order to".
- Do not repeat the same content multiple times.

## Self-Improvement

- After every coding session, if I correct a pattern, add it to this file to improve your instructions.
