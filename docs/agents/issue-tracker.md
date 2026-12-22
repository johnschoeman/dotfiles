# Issue Tracker: Multica

Issues live in Multica, workspace `cygnus-x-1-zlxg`, project `dotfiles` (ID `03a306ac-c2f3-49e5-ba8d-ddb9bd92ce55`). Use the `multica` CLI.

## Conventions

- Ticket IDs: `T-<n>`, for example `T-30`. Put the ID first in commit titles.
- Create: `multica issue create --project 03a306ac-c2f3-49e5-ba8d-ddb9bd92ce55 --title "..." --description-file <file>`
- Read: `multica issue get <id>`
- List: `multica issue list`
- Comment: `multica issue comment`
- Set status: `multica issue status <id> <status>`
- Apply labels: `multica issue label`
- Blocking edges: `--blocked-by <id>` on create

## When a skill says "publish to the issue tracker"

Create a Multica issue in the `dotfiles` project.

## When a skill says "fetch the relevant ticket"

Run `multica issue get <id>`.
