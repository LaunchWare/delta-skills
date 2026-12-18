# Requirements Under One Heading in Capability Specs

| Status        | accepted       |
| :------------ | :------------- |
| Date          | 2026-12-18     |
| Change        | `first-skills` |
| Supersedes    | none           |
| Superseded by | none           |

## Context

Capability specs went from the `#` title straight to `### Requirement:` headings. The outline skipped a level, which markdownlint reports, and an outline is how agents and people find their way around a spec.

## Decision

A capability spec's requirements sit under one `## Requirements` heading. Requirements stay level-3 and scenarios level-4, so `spec-changes.md` keeps its shape: `## capabilities/<name>.md`, then `### ADDED Requirement:`.

## Alternatives Considered

- **Requirements as level-2 headings:** no gap, but a spec-change entry would no longer mirror the heading it edits, and it would break every existing spec's heading levels.
- **Keep the gap and turn off the heading-level rule for specs:** the outline stays broken for the sake of not changing the format.

## Consequences

- A breaking format change: the standard moves to 0.4.0, and existing specs gain the heading.
- Applying an ADDED requirement appends it at the end of the Requirements section.
