# Installed with the skills CLI, Not as a Dependency

| Status        | proposed     |
| :------------ | :----------- |
| Date          | 2026-12-18   |
| Change        | first-skills |
| Supersedes    | none         |
| Superseded by | none         |

## Context

The skills are installed into several agent harnesses. The docs named "the `skills` / openskills CLI", which are two different tools, and said nothing about whether this repository or an adopting one must depend on either. ai-skills keeps `openskills` as a devDependency so its maintainer can install from it, and an adopting repository should not need a tool to follow the standard ([plain markdown, not the OpenSpec CLI](20261218-plain-markdown-not-the-openspec-cli.md)).

## Decision

The documented way to install the skills is Vercel's [`skills` CLI](https://github.com/vercel-labs/skills), run with pnpm: `pnpm dlx skills add LaunchWare/delta-skills`. It reads `skills/<name>/SKILL.md` from the repository and links each skill into the harnesses it detects. Nothing depends on it: it is not in this repository's `package.json`, no skill lists it as a prerequisite, and copying a skill's directory into a harness installs it just as well.

## Alternatives Considered

- **openskills, as ai-skills uses:** supports fewer harnesses, and the skills would have to be harness-agnostic for an installer that is not.
- **The CLI as a devDependency here:** serves only the maintainer's own installs, and puts that setup in every contributor's lockfile.
- **The CLI as a prerequisite for adopting repositories:** contradicts the non-goal of a tool a repository must install to follow the standard.

## Consequences

- A skill must keep working when installed alone, as a copied directory: bundled templates and declared prerequisites stay necessary.
- The repository layout is the install contract: a skill lives at `skills/<name>/SKILL.md`, and moving it breaks installs.
- Instructions name pnpm commands; npm and other package runners work the same way and are not documented separately.
