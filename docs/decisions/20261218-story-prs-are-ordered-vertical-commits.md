# Story PRs Are Ordered Vertical Commits Within a Size Budget

| Status        | proposed     |
| :------------ | :----------- |
| Date          | 2026-12-18   |
| Change        | first-skills |
| Supersedes    | none         |
| Superseded by | none         |

## Context

Story PRs built with an agent came out large, and a reviewer could not connect the dots across them. Grouping the changes after the fact, with a generated review guide, made them easier to read but no smaller and no more coherent. The reviewer is the author or a senior collaborator, and the work is mostly in monorepos.

## Decision

- **Size is settled in design.** A story is at most about three days of work and about 500 changed lines of source, never more than 600; tests, docs, lockfiles and generated files do not count. Stories split along behavior, keeping each a thin end-to-end slice, never by layer. Stories touching the same files block one another.
- **A story is one PR of ordered vertical commits.** Each commit is one behavior with its tests, code and doc lines: prefactoring first, then the thinnest end-to-end path, then edge cases and errors. `delta-implementation` proposes the commit scheme in its plan, once it has read the code, for the user to approve. A story that outgrows the budget during the build goes back to `design.md` to be split.
- **The description is short and fixed:** what and why, a reading guide by commit, proof (tests, checks, and CI's screenshots or recordings), and the review focus, including agent findings accepted as risks.
- **Two reviews, as two stages:** `delta-agent-review`, in a context that did not build the PR, for correctness, security, coherence and doc drift, with findings screened by the author; then `delta-human-review`, which guides a person's review and, above about 300 source lines or five commits, generates a fuller reading guide.
- **Fixes after review are new commits,** and PRs are squash-merged.

## Alternatives Considered

- **Stacked PRs for a large story:** each layer gets a small diff, but stacks cost rebasing and coordination, and layers split a story horizontally. A story too large to review is split in design instead.
- **Grouping changes after the fact with a review guide:** kept as a reading aid in `delta-human-review`, but it leaves the PR as large and as tangled as it was built.
- **Docs, then tests, then code, as separate commits:** orders the PR by phase, not by behavior, so no commit shows one behavior whole.
- **One review stage doing both:** the agent review's findings must be addressed before a person's review is worth starting, so the two cannot be one step.
- **Preserving the commits on `main` with a rebase merge:** keeps more history than a monorepo wants; the commits serve the review.

## Consequences

- Stories are smaller and more numerous, and `delta-design` estimates their size.
- The lifecycle gains a stage: review is `delta-agent-review` then `delta-human-review`, and `delta-archive` is step 7. The skill names in [skills named by lifecycle stage](20261218-skills-named-by-lifecycle-stage.md) are refined to match; the naming rule holds.
- An agent finding never reaches the PR unless the author records it as an accepted risk.
