# Designs Are Reviewed in Detail Before Stories

| Status        | accepted   |
| :------------ | :--------- |
| Date          | 2026-12-31 |
| Change        | none       |
| Supersedes    | none       |
| Superseded by | none       |

## Context

`delta-design` asked for durable decisions as single lines, and for a target design only when the system's structure changed. It never mentioned security, although `prd-to-plan`, the skill it replaced, listed the authorization approach. On a real change that added four tables and private file storage, it produced one line of schema, no diagram and no account of who could reach what. The user was shown only the stories, and found the design too thin to judge.

## Decision

Every design has a target design, written by topic, with a section only for the topics the change touches. Security and privacy is the exception: it is always there, as one sentence when nothing is new. The user approves the design before it is broken into stories. It describes the whole change rather than one story, so a story that departs from it corrects it in the same PR.

## Alternatives Considered

- **Leave the detail to each story's plan in `delta-implementation`:** the schema and access rules span stories, so the first story would settle them for the rest, one PR at a time and after the tracker items exist.
- **Require every section in every design:** small changes would fill up with empty headings, which readers learn to skip.

## Consequences

- A design takes longer to write and has a review of its own before the breakdown.
- A wrong table or a missing permission check can be caught before any code exists.
- Repositories on 0.9 keep their designs as they are; new ones follow 0.10.
