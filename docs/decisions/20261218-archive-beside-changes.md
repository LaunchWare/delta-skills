# The Archive Sits Beside Changes, Dated YYYYMMDD

| Status        | accepted       |
| :------------ | :------------- |
| Date          | 2026-12-18     |
| Change        | `first-skills` |
| Supersedes    | none           |
| Superseded by | none           |

## Context

Closed changes moved from `docs/changes/<id>/` to `docs/changes/archive/YYYY-MM-DD-<id>/`. That move put the folder one level deeper, so every relative link inside it (a design's `../../decisions/…`) stopped resolving, and the tracker items that link to the change folder pointed at a path that no longer existed. The archive's date format also differed from decision records' `YYYYMMDD`.

## Decision

Closed changes and archived legacy documents live in `docs/archive/YYYYMMDD-<id>/`, a sibling of `docs/changes/`. A change folder keeps its depth when it moves, so its relative links still resolve. `delta-archive` repoints the change's tracker items at the archived folder. Change ids stay plain slugs with no date: open changes need no order, and the date is added when the change closes.

## Alternatives Considered

- **Keep `docs/changes/archive/`:** breaks every relative link in an archived change.
- **Link tracker items to a commit permalink:** survives the move, but shows a stale copy while the change is open.
- **Date change ids at creation:** ids are slugs, so they don't collide the way sequence numbers do, and open changes need no chronological order.

## Consequences

- `docs/changes/` holds only open changes.
- `delta-archive` needs write access to the tracker for the repoint.
- Links into a change from outside it (from a decision's Change row, for example) still change path when it is archived; those are written as the change id, not as a link.
