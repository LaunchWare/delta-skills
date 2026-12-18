# User Stories, Bugs and Chores, Not Slices

| Status        | accepted       |
| :------------ | :------------- |
| Date          | 2026-12-18     |
| Change        | `first-skills` |
| Supersedes    | none           |
| Superseded by | none           |

## Context

`design.md` broke a change into "slices", from the tracer-bullet technique the predecessor skill `prd-to-plan` used. Running `delta-design` on nextnotes showed the term means nothing to product people, who plan and track work as user stories, bugs and chores, and whose trackers (Shortcut, Pivotal, GitHub labels) use the same three kinds.

## Decision

`design.md` lists the change's work under `## Stories`, in build order. Each story is a user story, a bug or a chore, headed `### User story: <title>`, `### Bug: <title>` or `### Chore: <title>`, and each type has its own shape: a user story states "As a", "I want to" and "So that", each on its own line; a bug states what happens, what should happen and how to reproduce it; a chore states why it is needed. All three name the stories that block them, and carry acceptance criteria under their own heading, stated as functional outcomes rather than interface elements or implementation, and ship as one PR. Tracker items are created one per story, of the matching type.

Cutting a user story as a thin vertical slice stays as guidance in `delta-design`; the word does not appear in documents or tracker items. Earlier records that say "slice" mean a story.

## Alternatives Considered

- **Keep "slices":** an engineering term product people would have to learn, and no tracker has it.
- **Numbered stories with a Type line (`### Story 1:`):** keeps a number to cite, but the type, which is what a reader scans for, is hidden in the body.
- **One shape for all three types:** forces a user-story sentence onto bugs and chores, where it reads as filler.

## Consequences

- Product people can read `design.md` and the tracker in the terms they already use.
- The standard's `design.md` format changes, so it moves to version 0.5. A repository on 0.4 keeps its slices until it moves.
- A chore can now land infrastructure before the user story that needs it, which the old rule folded into that story; `delta-design` still prefers folding it in.
