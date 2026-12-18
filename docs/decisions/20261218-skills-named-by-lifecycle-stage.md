# Skills Named `delta-<stage>`, Order Documented Rather Than Numbered

| Status        | accepted                                               |
| :------------ | :----------------------------------------------------- |
| Date          | 2026-12-18                                             |
| Change        | none (recorded at founding, from the design interview) |
| Supersedes    | none                                                   |
| Superseded by | none                                                   |

## Context

The predecessor skills (architectural-interview, write-a-prd, prd-to-plan, do-work, pr-review) were verb phrases from different times. Nothing in their names showed where each fit in the lifecycle.

## Decision

Skills are named `delta-<stage>` with a spelled-out noun: delta-discovery, delta-requirements, delta-design, delta-implementation, delta-review, delta-archive, plus delta-onboarding and delta-audit. The order is documented in STANDARD.md §1 and in each skill's description, and each skill ends by naming the next.

## Alternatives Considered

- **Numbered names (1-requirements):** break when a step is inserted.
- **A documentation- prefix for the repository-level skills:** long, and splits the family.

## Consequences

- Alphabetical listings don't show the order; the descriptions do.
- The family reads as one with delta-v.
