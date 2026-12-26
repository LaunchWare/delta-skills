# Tracker Items May Precede the Change

| Status        | superseded                                         |
| :------------ | :------------------------------------------------- |
| Date          | 2026-12-18                                         |
| Change        | `first-skills`                                     |
| Supersedes    | `20261218-repository-is-the-source-of-truth`       |
| Superseded by | `20261226-a-bugs-tracker-item-holds-its-diagnosis` |

## Context

All documentation lives in the repository, and trackers get tracking items only. Onboarding nextnotes turned up a question that needed specifying (which status counts as waiting) before anyone was ready to open a change for it. With tracker items allowed only as links to a change folder, there was nowhere to record it.

## Decision

All documentation lives in the repository. Trackers get tracking items only: a summary, a link to the change folder, and one item per slice. The tracker is inferred from the git remote, named in AGENTS.md when it can't be.

A tracker item may exist before its change folder, for work that still needs shaping. It states the problem and nothing the change will later decide. When `delta-requirements` creates the change folder, it links the item to it.

## Alternatives Considered

- **The PRD as a tracker issue:** not versioned with the code, can't sit beside its spec changes, and differs by client tracker.
- **A change folder for every open question:** a PRD with nothing decided in it, and a folder that may never become a change.
- **A list of open questions in the repository:** a second backlog beside the tracker, kept by hand.

## Consequences

- The skills need small per-tracker adapters for creating and linking items, and a print-the-links fallback.
- Client teams still see familiar tracker items.
- `delta-requirements` looks for an existing tracker item before creating one.
