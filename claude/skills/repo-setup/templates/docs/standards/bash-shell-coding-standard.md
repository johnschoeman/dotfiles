# Bash/Shell Coding Standard

Conventions for Bash scripts in this repo.

## Scope

| Script kind | Definition | Example paths |
| --- | --- | --- |
| Standalone script | Run from a terminal. Takes arguments or flags. May print freely | `scripts/*.sh` |
| CI script | Run by a pipeline. Non-interactive. Configured by environment variables. Its exit code gates the build | `scripts/ci/*.sh` |

Rules apply to both kinds unless a section says otherwise.

## Shebang and Strict Mode

| Script kind | Shebang | Strict mode |
| --- | --- | --- |
| Standalone or CI script | `#!/usr/bin/env bash` | `set -euo pipefail` right after the header comment |
| Script that branches on exit codes (`foo; STATUS=$?; if ...`) | `#!/usr/bin/env bash` | `set -uo pipefail`, without `-e` |

`-e` exits on `foo`'s nonzero status before the check runs. Drop `-e` in that case. Do not fight it with subshells or `|| true`.

## Header Comment Block

Open every script with a comment block after the shebang, in this order:

1. One-line summary
2. `Usage:` example invocations, if the script takes arguments
3. `Requires:` required env vars or tools. CI scripts list every env var they read and mark optional ones
4. `Notes:` the non-obvious why: a design decision, gotcha or constraint

## Path Resolution

Resolve paths from the script's own location. Never assume the caller's `cwd`:

```bash
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
```

Adjust the `..` segments to the script's depth.

## Variables

| Rule | Example |
| --- | --- |
| Env, exported and config-like variables are `UPPER_CASE` | `REPO_ROOT`, `OUTPUT_FILE` |
| Local variables are `lower_case`, declared with `local` | `local name="$1"` |
| Quote every expansion | `"$CLI" "$@"` |
| Use `${VAR:-default}` for fallbacks | `"${BASE_BRANCH:-main}"` |
| Put multi-value data in arrays | `ignores+=("$path")`, then `"${ignores[@]}"` |

## Inputs

| Script kind | Convention |
| --- | --- |
| Standalone | Accept arguments or flags. Print usage and `exit 1` on missing or invalid arguments |
| CI | Read env vars. Never prompt. Validate required vars at the top, before doing work |

## Functions

- Name functions in `lower_snake_case`.
- Declare parameters as named `local` variables at the top, not `$1` and `$2` inline.
- Keep each function to one task.

## Error Handling

- Print errors to stderr (`>&2`), then `exit 1`.
- In CI scripts, exit nonzero only when the script cannot do its job: a missing tool or env var. Findings from the tool's actual job never fail the build.

## Quoting

- Double-quote every expansion and command substitution.
- Use `[[ ... ]]` in Bash-only scripts, not `[ ... ]`.
- Use `"${arr[@]}"`, never `${arr[@]}` or `${arr[*]}`.

## Comments

Explain why, not what. Reserve comments for a non-obvious constraint, a workaround or a decision that would otherwise look arbitrary.

## Rules

- When a convention is not covered here, follow the [Google Shell Style Guide](https://google.github.io/styleguide/shellguide.html).

## Exclusions

- POSIX `sh` portability. Scripts pin to Bash.
- `zsh` and `fish` syntax. Scripts run under Bash regardless of the interactive shell.
- Whether `shellcheck` runs in CI. Record that in the repo's `CLAUDE.md`.
