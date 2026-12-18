# Prettier and markdownlint, One Paragraph Per Line

| Status        | accepted       |
| :------------ | :------------- |
| Date          | 2026-12-18     |
| Change        | `first-skills` |
| Supersedes    | none           |
| Superseded by | none           |

## Context

The repository's markdown was written by hand and by several agents, and it drifted: some files hard-wrapped at about 95 columns, others not wrapped at all, with differing table and list styles. Nothing checked it.

## Decision

Prettier formats every markdown file outside `docs/archive/`, with `proseWrap: "never"`: one paragraph per line. markdownlint-cli2 checks what Prettier does not fix, with the rules that conflict with Prettier turned off. `pnpm check` runs both and the template sync check, locally and in CI. The archive is never reformatted, because archived documents stay byte-identical.

## Alternatives Considered

- **Hard wrapping at a fixed width:** reads better in a terminal, but a one-word edit reflows the paragraph and buries the change in the diff.
- **markdownlint alone:** reports formatting problems that Prettier fixes without discussion.
- **Prettier alone:** leaves skipped heading levels, missing code fence languages and similar problems unreported.

## Consequences

- Diffs of prose show the sentence that changed.
- The Tier 1 lint, planned in `first-skills`, can be built as markdownlint custom rules and run by the same command.
- Repositories that adopt the standard are free to format their markdown as they like; this is how this repository formats its own.
