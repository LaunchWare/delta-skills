# Separate Living Documentation from Changes

| Status        | accepted                                               |
| :------------ | :----------------------------------------------------- |
| Date          | 2026-12-18                                             |
| Change        | none (recorded at founding, from the design interview) |
| Supersedes    | none                                                   |
| Superseded by | none                                                   |

## Context

PRDs and design documents were written to build a feature, then left in place. As the software moved on they stayed and read as if current, and agents treated them as truth. This is the main source of documentation entropy.

## Decision

Documentation is split into a living layer (product overview, capability specs, architecture overview, decisions) that describes the system as it is now, and change folders (PRD, design, spec changes) that record intent and are archived when the change ships. Only the living layer must be kept true.

## Alternatives Considered

- **Keep PRDs and design documents current in place:** every change would mean finding and editing many overlapping documents, which is the work that wasn't getting done.
- **Spec-as-source (the spec is the only maintained artifact):** no current tool does this reliably.

## Consequences

- A PRD is allowed to go stale, because it is a dated record.
- There is a specific moment (archiving) when the living layer is reconciled.
- The living layer needs its own templates and size limits so it doesn't sprawl.
