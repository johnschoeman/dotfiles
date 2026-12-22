# General Code Standard

Conventions for all code in this repo. Reliability, testability, readability and maintainability take priority over following a convention prescriptively.

## Conventions

| Convention | Rule | Avoid |
| --- | --- | --- |
| Solve business problems | Measure success by problems solved, not code volume | Optimizing for lines of code or ticket count |
| Mostly-functional style | Prefer pure functions and immutable data. Push I/O to the edges | Hand-rolled monads, category-theory abstractions |
| Domain-driven naming | Name constructs after real domain concepts | Folders named `utils`, `helpers`, `components` |
| Type-driven development | Write types before implementations | |
| Test-driven development | Write tests before implementations | |
| Types vs. tests | When forced to choose, spend time on types | |
| Comments | Describe why, never how. Only when non-obvious | Comments restating the code. `TODO` comments |
| Legacy code | New code follows current standards. Modernize legacy code you modify | Standalone modernization mixed into feature work |

## Naming

| Do | Avoid |
| --- | --- |
| `securityProfessional`, when the domain says "Security Professional" | `user`, `guard` |
| `login/`, `insights/`, `scanners/` | `utils/`, `components/`, `helpers/` |

## Types and Tests

| Technique | Guarantees | Boundary |
| --- | --- | --- |
| Type-driven development | Soundness: what the program will not do | Bottom boundary |
| Test-driven development | Correctness: what the program will do | Top boundary |

## Comments

Before adding a comment, ask in order:

1. Could the code be refactored to avoid it?
2. Could the explanation go in the commit message?
3. Could a better name replace it?

Do not leave `TODO` comments. Open an issue that describes the work.

**Don't:**

```typescript
// Check if the user is authenticated, is an admin, and the page is not loading
if (isAuthenticated && isAdmin && !loading) {
  doSomething();
}
```

**Do:**

```typescript
const canUserEdit = isAuthenticated && isAdmin && !loading;

if (canUserEdit) {
  doSomething();
}
```

## Legacy Code

- Follow current standards in all new code.
- Modernize legacy code you modify for new work.
- Leave legacy code alone where modernizing is too costly or risky: broad refactors, cross-module API changes, code without tests.
- Update whole functions, not single lines. Never mix styles inside one function.
- Keep modernization-only changes out of unrelated feature commits.

## Rules

- Treat these as defaults, not absolutes.
- When types and tests compete for limited time, prefer types.

## Exclusions

- Language-specific formatting, linting and typing rules live in that language's standard.
- Domain-driven naming means time-boxed naming judgment, not a full DDD methodology.
