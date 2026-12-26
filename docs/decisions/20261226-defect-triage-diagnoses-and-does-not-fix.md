# Defect Triage Diagnoses and Does Not Fix

| Status        | accepted             |
| :------------ | :------------------- |
| Date          | 2026-12-26           |
| Change        | none (direct change) |
| Supersedes    | none                 |
| Superseded by | none                 |

## Context

The lifecycle had no way in for a bug whose cause is unknown. `delta-implementation` builds a fix once the behavior is stated, but nothing found out what was wrong. Investigating means reading production telemetry, often under pressure to act, with tools that differ in every repository.

## Decision

`delta-defect-triage` investigates, reproduces and diagnoses a bug, then hands it to the skill that builds or plans the fix. It is read-only on live systems, and reads telemetry but not production databases unless `AGENTS.md` explicitly allows it. It recommends code mitigations and builds none. It finds its evidence sources by the kind of evidence they hold, and names no product. The diagnosis is recorded in the bug's tracker item, after the user agrees to it.

## Alternatives Considered

- **Fixing the bug end to end:** one skill for the whole job, but it duplicates `delta-implementation`'s plan, build and gate rules.
- **Running live mitigations with approval:** faster relief, but an agent acting on production in an incident can do more harm than the bug.
- **Opening revert PRs itself:** saves a step in an incident, but puts PR rules in two skills.
- **Reading any source `AGENTS.md` does not forbid:** more evidence, but unsafe where nobody has written the rule down.
- **An investigation document in the repository:** durable, but a new document type that goes stale.

## Consequences

- A fix starts from a reproduction and a cause with a stated confidence.
- A mitigation passes through `delta-implementation`, so relief takes one more step. A revert of a merged PR skips the direct-change checklist and a probe ships as a PR with no behavior change, so neither waits for a change folder.
- Some bugs that only production data explains stay probable until a probe reports.
- A tracker item for a bug holds more than a summary: its diagnosis, as [A Bug's Tracker Item Holds Its Diagnosis](20261226-a-bugs-tracker-item-holds-its-diagnosis.md) allows.
