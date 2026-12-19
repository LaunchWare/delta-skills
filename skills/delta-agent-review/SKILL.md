---
name: delta-agent-review
description: Step 5 of the Delta change lifecycle, after delta-implementation and before delta-human-review. Reviews a story's PR from a clean context, one that did not build it, for correctness, security, coherence and docs the PR made untrue, and returns the findings privately to the author to fix, dismiss or accept as a risk; it posts nothing to the PR. Use when the user wants an agent or automated review of a pull request, a PR checked before a person reviews it, or asks whether a PR kept the docs up to date, in a repository that follows the Delta Documentation Standard.
---

# delta-agent-review

Reviews one PR the way a careful colleague who did not write it would, so that by the time a person reviews it, only intent and judgment are left. The output is a private list of findings for the author, who fixes, dismisses or accepts each one.

**Write scope.** None. This skill reads the repository, the PR and its CI, and writes nothing: no files, no commits, no comments, approvals or reviews on the PR.

## Prerequisites

### Required

- **A clean context.** The review is only worth having from a context that did not build the PR, such as a new session or one that has been cleared. If this conversation wrote or planned any of the PR's code, say so and stop.

### Optional

- **`gh`, authenticated**: check with `gh auth status`. Used to read the PR, its description, its commits and its CI. If absent, review the branch against the default branch with `git`, and ask the user for the description. Mention this once.

## Process

### Identify the PR

The user names the PR by number, URL or branch, or ask. Read its description, commits, diff, CI status and any review comments already on it ([REFERENCE.md](REFERENCE.md#reading-the-pr)). The description names the story; find it in `docs/changes/<id>/design.md`, with its acceptance criteria and the `spec-changes.md` entries it ships. A direct change has no story: its acceptance criteria are in the description, and the review also checks it against the standard's direct-change checklist ([REFERENCE.md](REFERENCE.md#docs-tier-2-of-the-standard)).

### Read before judging

Read, rather than skim:

1. Every changed file in full, not only the diff hunks, and its neighbors in the same directory.
2. The interfaces, types and schemas the changed code uses or implements, and the tests beside it.
3. Two or three existing features that do something similar: the baseline the PR is compared with.
4. The living docs: the docs index (the first line of each capability spec), then the specs, architecture overview and `accepted` decisions the change touches.

### Review

Work through each dimension in [REFERENCE.md](REFERENCE.md#dimensions): correctness, security, coherence, docs, conventions, tests and CI. Each finding needs evidence: the line, the grep, the sibling that does it differently, the requirement it contradicts. A suspicion with no evidence is not a finding; either find the evidence or leave it out. Skip what a formatter or linter catches.

### Report

Return the findings to the user, in the format in [REFERENCE.md](REFERENCE.md#the-report), ordered by severity. Post nothing to the PR: the author screens every finding, and decides for each whether to fix it, dismiss it, or accept it as a risk recorded in the description's Review focus.

### Finish

The findings go to `delta-implementation`, which addresses the ones the author keeps. Name it, and do not run it.
