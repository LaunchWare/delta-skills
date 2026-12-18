# The Repository Is the Source of Truth

| Status        | superseded                                             |
| :------------ | :----------------------------------------------------- |
| Date          | 2026-12-18                                             |
| Change        | none (recorded at founding, from the design interview) |
| Supersedes    | none                                                   |
| Superseded by | `20261218-tracker-items-may-precede-the-change`        |

## Context

PRDs were filed as GitHub issues, off the code's timeline. Client repositories use different trackers (GitHub, Shortcut, and others).

## Decision

All documentation lives in the repository. Trackers get tracking items only: a summary, a link to the change folder, and one item per slice. The tracker is inferred from the git remote, named in AGENTS.md when it can't be.

## Alternatives Considered

- **The PRD as a tracker issue:** not versioned with the code, can't sit beside its spec changes, and differs by client tracker.

## Consequences

- The skills need small per-tracker adapters for creating and linking items, and a print-the-links fallback.
- Client teams still see familiar tracker items.
