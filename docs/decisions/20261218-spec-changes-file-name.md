# Spec Changes Live in spec-changes.md

| Status        | accepted                                               |
| :------------ | :----------------------------------------------------- |
| Date          | 2026-12-18                                             |
| Change        | none (recorded at founding, from the design interview) |
| Supersedes    | none                                                   |
| Superseded by | none                                                   |

## Context

Each change needs a file listing the exact edits it makes to the capability specs. OpenSpec calls this a delta, which clashes with the delta- prefix of the skills and delta-v.

## Decision

The file is `spec-changes.md`. Entries carry the full new requirement text so the merge is mechanical. delta-archive writes the CHANGELOG.md entry from it.

## Alternatives Considered

- **delta.md:** clashes with the brand.
- **spec-delta.md:** still uses delta with a second meaning.
- **A changelog:** a changelog is prose for users and accumulates forever. This file is exact edits, applied once, then frozen.

## Consequences

- CHANGELOG.md comes from the change for free.
- spec-changes.md can't be a loose description of the difference.
