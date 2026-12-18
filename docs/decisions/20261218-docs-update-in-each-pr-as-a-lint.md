# Docs Update in Each PR, Enforced as a Lint

| Status        | accepted                                               |
| :------------ | :----------------------------------------------------- |
| Date          | 2026-12-18                                             |
| Change        | none (recorded at founding, from the design interview) |
| Supersedes    | none                                                   |
| Superseded by | none                                                   |

## Context

Docs can be updated either with the code or in a separate step after merge. A separate step leaves main ahead of its docs and is written later by someone, or some model, with less context.

## Decision

Each PR updates the living docs it makes untrue. When that intent fails, three tiers catch it: a structural script in CI (blocking; a warning for an unchanged docs folder), a model check in review (advisory and screened), and a periodic audit. Repositories still adopting the standard run Tier 1 as warnings.

## Alternatives Considered

- **A separate archive step after merge that updates the docs:** kept, but only as the end-of-change merge and safety net, not as the main mechanism.
- **A blocking model check:** a model's opinion, especially a local model's, shouldn't block a merge.

## Consequences

- Every behavior-changing PR carries doc changes, including in client repositories.
- Refactors clear the warning with a "No behavior change" line in the PR description.
