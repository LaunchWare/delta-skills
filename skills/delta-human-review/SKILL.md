---
name: delta-human-review
description: Step 6 of the Delta change lifecycle, after delta-agent-review and before the next story's delta-implementation or delta-archive. Prepares a person's review of a story's PR once the agent review's findings are addressed, and for a large PR generates a reading guide that walks the commits in order, maps each to the story's acceptance criteria and links every place to look closely to where the reviewer can comment on it. Use when the user wants to review a PR themselves, wants a guided review, walkthrough or reading guide of a pull request, or asks where to start reviewing a large PR, in a repository that follows the Delta Documentation Standard.
---

# delta-human-review

Gets a person through a PR in the order it was built, so they can connect the dots: what each commit does, which acceptance criteria it meets, and where their judgment matters. The review itself, and every comment, stays the person's, on the PR.

**Write scope.** A guide outside the repository, and, with Plannotator, a guide saved in Plannotator. Nothing in the repository, and nothing on the PR.

## Prerequisites

### Optional

- **`gh`, authenticated**: check with `gh auth status`. Used to read the PR and to build links into it. If absent, guide the review from the branch with `git`, with commit and file references instead of links. Mention this once.
- **Plannotator**: check with `command -v plannotator`. Used to open the guide beside the diff, where the reviewer comments in place. If absent, write the guide as markdown with links into the PR. Mention this once.

## Process

### Identify the PR

The user names the PR by number, URL or branch, or ask. Read its description, commits and diff, and find its story in `docs/changes/<id>/design.md`: the acceptance criteria are the map the guide follows. A direct change has no story; its acceptance criteria are in the description.

Check the description's Review focus for the `Agent review:` line. If it is missing, no agent review is recorded: tell the user, and say so at the top of any guide. The review goes ahead either way.

### Size it

Measure the PR's changed source lines and count its commits ([REFERENCE.md](REFERENCE.md#size)).

- **Below about 300 changed source lines and at most five commits:** the description's reading guide is enough. Check it against the commits, in order; tell the user where it is wrong or missing a commit, then point them to it. Stop there.
- **Above either:** generate the full guide.

### Generate the guide

Read each commit's diff in order and write the guide ([REFERENCE.md](REFERENCE.md#the-guide)):

1. **Intent:** the story, its acceptance criteria, and in a sentence or two what the PR does to meet them.
2. **One section per commit, in order:** what the reviewer learns from it, the criteria it meets, and each changed file with a line on its change. Name the places to look closely: decisions with alternatives, error and security paths, changed contracts, anything surprising.
3. **Risks:** the accepted risks the description's Review focus records, each with where it lives in the code.

The guide is for navigation: every commit and every place to look closely links to the spot in the PR where the reviewer can comment on it. It never repeats the diff or argues for the code.

### Open it

- **Plannotator available:** save the guide against the PR's diff and open the review on it ([REFERENCE.md](REFERENCE.md#plannotator)). The reviewer reads the guide beside the diff and comments in place.
- **Otherwise:** write the guide as markdown to a file outside the repository, print it, and give its path.

### Finish

After the review, the PR's remaining feedback goes to `delta-implementation`. Once it merges, the next stage is `delta-implementation` for the next story, or `delta-archive` after the change's last story. Name the one that applies, and do not run it.
