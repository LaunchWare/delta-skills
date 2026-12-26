# A Bug's Tracker Item Holds Its Diagnosis

| Status        | accepted                                        |
| :------------ | :---------------------------------------------- |
| Date          | 2026-12-26                                      |
| Change        | none (direct change)                            |
| Supersedes    | `20261218-tracker-items-may-precede-the-change` |
| Superseded by | none                                            |

## Context

A tracker item may exist before its change folder, stating the problem and nothing the change will later decide. `delta-defect-triage` diagnoses a bug before anyone fixes it, and the diagnosis needs a home that the fix, whether a direct change or a story, can start from.

## Decision

All documentation lives in the repository. Trackers get tracking items only: a summary, a link to the change folder, and one item per story. The tracker is inferred from the git remote, named in `AGENTS.md` when it can't be.

A tracker item may exist before its change folder, for work that still needs shaping. It states the problem and nothing the change will later decide. A bug's item may also hold its diagnosis: the impact, how to reproduce it, the cause with its confidence, the evidence, and a one-line direction for the fix, but no design. When `delta-requirements` creates the change folder, it links the item to it.

## Alternatives Considered

- **An investigation document in the repository:** durable, but a new document type that goes stale once the bug is fixed.
- **Only a summary in the item, with the diagnosis left in the conversation:** the fix would start without the reproduction and the evidence.

## Consequences

- The skills need small per-tracker adapters for creating and linking items, and a print-the-links fallback.
- Client teams still see familiar tracker items.
- `delta-requirements` looks for an existing tracker item before creating one, and `delta-defect-triage` does too, before filing a diagnosis.
- A diagnosis in a public tracker is visible to anyone, so it carries no personal data, secrets or vulnerability details.
