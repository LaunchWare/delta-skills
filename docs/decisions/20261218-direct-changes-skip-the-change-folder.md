# Direct Changes Skip the Change Folder

| Status        | accepted     |
| :------------ | :----------- |
| Date          | 2026-12-18   |
| Change        | first-skills |
| Supersedes    | none         |
| Superseded by | none         |

## Context

The standard exempts only refactors that change no behavior from the change lifecycle. Every behavior change, however small, needs a PRD, a design and an archive step: making Plannotator bind to the LAN by default in a dotfiles repository would take all three. Other processes scale ceremony to the stakes. Rust skips an RFC for changes that fit one PR, have narrow impact and are uncontroversial. Kiro keeps its bugfix spec for critical paths and unclear causes, and Spec Kit's bug path needs no feature workflow. OpenSpec says to match the ceremony to the stakes. None of them says whether the light path keeps the living specs true; Delta already requires every PR to.

## Decision

A behavior change may be a **direct change**: one PR that edits the capability spec itself, with no change folder. It qualifies only when every item holds:

1. It ships as one PR within the story size budget.
2. It changes at most one capability spec, and adds or removes no capability.
3. It touches no contract or migration. A security or privacy trade-off is allowed when the PR adds a decision record stating it.
4. The behavior needs no agreement before it is built.
5. It edits no requirement that an open change's `spec-changes.md` modifies, removes or renames; such work becomes a story in that change.

When in doubt, open a change. A direct PR adds its own `CHANGELOG.md` entry under `## [Unreleased]`, following [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), states its acceptance criteria in its description, and links and closes a tracker item if one exists. `delta-implementation` runs the check when a request names no story, and `delta-agent-review` reports a direct PR that fails it. `delta-archive` reports, and leaves unapplied, an entry whose requirement a direct PR edited after the change opened.

## Alternatives Considered

- **A minimal change folder holding only `spec-changes.md`:** keeps a dated record of intent, but adds a folder and an archive step to a two-line change. The PR description and changelog entry carry the record.
- **Widening the refactor exemption to "changes too small to plan":** least wording, but blurs no behavior change, which skips spec updates, with small behavior change, which does not.
- **A line-count threshold:** easy to check, but lines are a poor proxy for risk.
- **The author's judgment, guided by examples:** cheapest, and the most open to "this is small, skip it".
- **A separate skill for the direct path:** duplicates `delta-implementation`'s plan, build and gate rules, and names a shortcut rather than a stage.

## Consequences

- Small behavior changes ship in one PR, and the specs stay true through the same rule as every other PR.
- Eligibility is a judgment against a checklist, checked again by the agent review.
- A direct change leaves no change folder, so intent lives in the PR description, the changelog entry and any decision record.
- `delta-archive` has to detect requirements edited outside the change before applying its entries.
