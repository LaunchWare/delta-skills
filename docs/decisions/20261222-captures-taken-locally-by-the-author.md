# Captures Taken Locally By The Author

| Status        | accepted             |
| :------------ | :------------------- |
| Date          | 2026-12-22           |
| Change        | none (direct change) |
| Supersedes    | none                 |
| Superseded by | none                 |

## Context

A PR that changes a screen is easier to review with a picture of it. The PR template asked for screenshots "linked once CI has produced them", which left them out wherever CI publishes none. The skills run in repositories with different end-to-end tools, CI systems and code hosts.

## Decision

`delta-implementation` captures the visible outcome itself, before opening the PR, with whatever end-to-end tool the repository has, and attaches it to the description through the code host. The skill describes what to capture and names no required tool.

## Alternatives Considered

- **CI artifacts:** they match every run, but a reviewer has to download them, and each repository has to set them up.
- **CI posting to the PR:** always fresh and inline, but it needs write permission on PRs, per-repository setup and a rule for which PRs qualify.
- **Images committed to a branch:** they leave binary files in the history.
- **Visual regression tests:** they answer whether anything changed, not what this PR changes, and their baselines vary by machine.

## Consequences

- It works without any CI setup, and only PRs with something to show carry a capture.
- A capture can go stale when a later commit changes the screen, so the skill replaces it when a review fix does.
- Uploading depends on the code host. Where it cannot be done from the command line, the user attaches the files.
