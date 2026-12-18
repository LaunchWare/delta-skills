# Open Source Under the MIT License

| Status        | accepted       |
| :------------ | :------------- |
| Date          | 2026-12-18     |
| Change        | `first-skills` |
| Supersedes    | none           |
| Superseded by | none           |

## Context

The standard, its templates and the skills are meant to be open: any team can adopt the standard, and any agent harness can run the skills. LaunchWare's software factory, which runs the skills, stays proprietary. The repository is public on GitHub under the LaunchWare organization, and a public repository without a license is visible but cannot legally be reused.

## Decision

Everything in this repository is licensed under MIT, copyright LaunchWare: `STANDARD.md`, `templates/`, `skills/`, `scripts/` and `docs/`.

## Alternatives Considered

- **Apache-2.0:** adds an explicit patent grant and notice requirements, which a repository of markdown and shell scripts does not need.
- **A Creative Commons license for the standard and MIT for the rest:** two licenses for one repository, and templates and skills are copied into adopting repositories alongside code, where MIT is the familiar choice.
- **No license:** the repository could be read but not adopted, which defeats an open standard.

## Consequences

- Adopting repositories can copy the templates and skills, modified or not, keeping the copyright notice.
- Nothing proprietary may be added here; the invariant that the standard, templates and skills name no proprietary product stays.
