# Deterministic Tooling Lives Outside the Skills Repository

| Status        | proposed     |
| :------------ | :----------- |
| Date          | 2026-12-18   |
| Change        | first-skills |
| Supersedes    | none         |
| Superseded by | none         |

## Context

`first-skills` planned the Tier 1 lint and a script that applies spec changes as scripts in this repository. Building the lint showed it is a product of its own: code with tests, a dependency on markdownlint, and a release that adopting repositories install. This repository is otherwise markdown: the standard, its templates and the skills.

## Decision

Deterministic tooling that adopting repositories install, starting with the Tier 1 lint and the spec-change applier, lives in its own open repository under the MIT license, not in delta-skills. It is deferred: `first-skills` ships without it, and the skills apply spec changes themselves as plain markdown edits. This repository keeps only scripts that maintain it, such as the template sync check.

## Alternatives Considered

- **Scripts in this repository's `scripts/`:** adopters would install the skills repository to get a lint, and the standard's release would be tied to the code's.
- **In delta-v:** Tier 1 would become proprietary, though the standard offers it to every adopting repository.

## Consequences

- delta-skills stays markdown, and its `pnpm check` runs no rules of its own.
- Until the tooling exists, Tier 1 of the standard has no implementation; the agent review (Tier 2) and the audit (Tier 3) carry the load.
- The skills must not depend on the tooling; when it exists, they use it if it is installed.
