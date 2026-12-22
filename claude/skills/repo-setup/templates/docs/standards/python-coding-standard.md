# Python Coding Standard

Formatting, linting, typing and functional-style conventions for Python in this repo.

## Toolchain

| Tool | Role |
| --- | --- |
| ruff | Formatter and linter |
| mypy | Static type checker |
| pytest | Test runner |
| pre-commit | Runs the checks on every commit |

Check the repo's own config (`pyproject.toml`, `.pylintrc`, `mypy.ini`, `setup.cfg`) before assuming this toolchain. Follow what the repo already uses. Do not migrate tools inside an unrelated change.

## Formatting

- Run the formatter in check mode in pre-commit. Code is formatted before it is committed.
- Use the formatter's defaults. Do not tune line length without a reason.
- Use 4 spaces. Never tabs.

## Typing

| Rule | Detail |
| --- | --- |
| Annotate public functions and methods | Parameters and return type. Treat hints as part of the API |
| Use built-in generics | `list[str]`, `dict[str, int]`, `X \| None`. Not `typing.List` or `typing.Optional` |
| Avoid `Any` | Prefer `TypedDict`, `Protocol` or a precise generic. Justify any `Any` in a comment |
| Prefer `Protocol` over ABCs | Use an ABC only when sharing implementation, not just a shape |
| Fully type new and touched public functions before merge | The type checker reports nothing on changed lines |

Treat these rules as aspirational in a repo whose pipeline has no type checker.

## Functional Style

| Rule | Detail |
| --- | --- |
| Prefer pure functions | Same input, same output. No mutation of arguments or module state. Push I/O, logging and mutation to the edges |
| Default to immutable value objects | `@dataclass(frozen=True)` over a mutable dataclass, tuple over list, `frozenset` over `set` |
| Do not mutate arguments | Return a new value |
| Prefer expressions over accumulation loops | Comprehensions over a `for` loop that builds a list or dict |
| Keep comprehensions single-clause | Extract a helper before nesting further |

## Testing

- Use pytest. Co-locate or mirror tests under `tests/`.
- Declare custom markers in the repo's pytest config. A new test category needs a marker declaration, not just a decorator.

## Rules

- Docstrings are optional. Add one to any non-obvious function.
- Use descriptive names. Reserve single letters for loop and index variables.
- When formatter and linter line-length limits disagree, run the formatter first. Treat the linter's limit as the outer bound for lines the formatter does not reflow, such as long strings and comments.

## Exclusions

- Domain-specific pytest markers. They belong in the repo that defines them.
- Naming and test-driven philosophy. See `general-code-standard.md`.
