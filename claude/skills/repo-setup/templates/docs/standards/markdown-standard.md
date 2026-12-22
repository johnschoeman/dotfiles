# Markdown Standard

Conventions for Markdown in this repo: filenames, structure, formatting and voice.

## Files and Directories

| Rule | Detail |
| --- | --- |
| Hyphenated filenames | `coding-conventions.md`, never `coding_conventions.md` |
| Every directory has a `README.md` | It indexes the directory. Read it before the files |
| One concept per file | Split a file that covers two unrelated topics |

## Formatting

| Rule | Detail |
| --- | --- |
| ATX headings | `#`, `##`. Never underline headings |
| Dash bullets | `-`, not `*` or `+` |
| No hard tabs | Indent with spaces |
| No trailing spaces | Strip them from every line |
| Consistent fences | Use triple backticks throughout a file |

## Docs Voice

| Rule | Detail |
| --- | --- |
| Action first | Lead with what to do. Put reference content after |
| Short declarative sentences | No embedded motivation or justification |
| No transitional prose | Headers carry the structure |
| No soft constructions | Cut "this allows you to", "which enables", "in order to" |
| No repetition | State each fact once |

## Instruction Readability

Applies to markdown that tells a reader what to do: skills, READMEs, runbooks, rules and agent instructions.

| Rule | Detail |
| --- | --- |
| One action per sentence | One action per sentence or bullet |
| Short sentences | 25 words or fewer. Split anything over about 30 |
| No nesting | Remove nested clauses and asides. Put background in its own sentence after the action |
| No conditional preamble | Action first, condition after |
| Numbered steps for sequences | Numbered list when order matters, bullets when it does not |
| Plain language | "Run", not "you might run". Avoid "may want to", "consider", "depending on" |
| Complete the step in place | Do not defer a step to "described later" |

## Linting

Enforce with markdownlint through a root `.markdownlint.yaml`. A repo may disable rules that do not fit legacy content, such as line length or inline HTML. Defer to the repo's config over this page.

## Rules

- When voice rules conflict with clarity on a complex topic, prefer clarity.

## Examples

- `api_reference.md` is wrong. Name it `api-reference.md`.
- A heading underlined with `=====` is wrong. Use `##`.
- "To install, after downloading and extracting the archive into a directory you can write to, you might run the installer." holds three actions in one hedged sentence. Rewrite as steps:
  1. Download the archive.
  2. Extract it to a directory you can write to.
  3. Run the installer.

## Exclusions

- Code comments, commit messages and PR descriptions.
- Reference tables, specs, quoted text and code blocks. Readability rules apply to instruction prose.
