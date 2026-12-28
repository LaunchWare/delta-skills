# The Archive Records What Shipped

| Status        | proposed       |
| :------------ | :------------- |
| Date          | 2026-12-28     |
| Change        | `first-skills` |
| Supersedes    | none           |
| Superseded by | none           |

## Context

A change is planned before it is built, and some of what it plans is sometimes cut: a story deferred to a later version, a decision that its story no longer needs. Archiving nextnotes' `first-release` met both. The standard said a dropped decision becomes `superseded`, but a superseded record must name the record that replaced it, and a dropped one has none.

## Decision

The archived change records what shipped. Before it is archived, `delta-archive` rescopes it with the user's agreement: a dropped story comes out of `design.md`, and what only it delivered comes out of `prd.md` and `spec-changes.md`. The deferred work is recorded in the product overview, as a later version or a known limitation, and the story's tracker item is closed as not planned. A `proposed` decision that is dropped is deleted, not superseded: it never took effect, so it is not history, and git keeps it.

## Alternatives Considered

- **Leave the plan as written and record the dropped stories in the archive PR's description:** the archived design then describes work that never shipped as part of the change, and a reader has to find the PR to learn otherwise.
- **Mark a dropped decision `superseded` with no replacement:** breaks the rule that a superseded record names its replacement, which keeps "follow the record that replaced it" always answerable.
- **Keep a dropped decision as `proposed`:** leaves a record that looks open forever, with no change left to settle it.

## Consequences

- The archive PR's first commit may edit the change folder and the product overview; the folder is never edited after it moves.
- Deferred work stays visible in the living layer rather than only in an archived PRD.
- A dropped decision's reasoning is found in git history, not in `docs/decisions/`.
