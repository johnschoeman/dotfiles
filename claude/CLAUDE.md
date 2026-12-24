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
- Create a directory without asking when it follows a pattern the repo already has, such as a per-item fixture or test folder. Ask before creating a new top-level directory or one that sets a new structure.
- When pinning a Nix tool or package version, pick one the nixpkgs binary cache already serves. Check with `nix build --dry-run`. Never pin a newer version that builds from source.
- Never run an interpreter (`python`, `python3`, `node`, `ruby`, `perl`) in a Bash call unless it runs a script file you wrote. A bare `python3 -` waits on stdin and hangs the call. Edit files with the Edit tool and parse JSON with `jq`.

## Docs Voice

When writing documentation or markdown:
- Action first: lead with what to do, put reference content (how it works, why) after.
- Short declarative sentences. No embedded motivation or justification inline.
- No transitional prose between sections. Headers carry the structure.
- Omit constructions like "this allows you to", "which enables", "in order to".
- Do not repeat the same content multiple times.

## Self-Improvement

- After every coding session, if I correct a pattern, add it to this file to improve your instructions.
