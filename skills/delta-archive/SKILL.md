---
name: delta-archive
description: Step 7 of the Delta change lifecycle, after the change's last story passes delta-human-review and merges; the last step of a change. Closes a change in docs/changes/<id>/ in one PR. It rescopes away any stories the user drops, applies the spec changes not yet in the specs and reports any a PR outside the change edited, accepts the change's proposed decisions, writes CHANGELOG.md entries, moves the folder to docs/archive/YYYYMMDD-<id>/ and repoints its tracker items there. Use when the user wants to archive, close, finish or wrap up a change, or says its last story has merged, in a repository that follows the Delta Documentation Standard.
---

# delta-archive

Closes a change so the living layer, the decisions and the changelog describe what it shipped, and the change folder becomes a dated record that is never edited again.

**Write scope.** The capability specs, for the spec-change entries no story applied; the change's decision records, and the ones they supersede, for their status; `CHANGELOG.md`; the change folder, which it moves, and edits only to rescope; the product overview, for work a rescope defers; and the change's tracker items, for their links and, for dropped stories, their state. Nothing else.

## Prerequisites

### Optional

- **`gh`, authenticated**: check with `gh auth status`. Used to check the stories' tracker items, open the PR and repoint the items. If absent, push the branch, print the description and the repoints, and leave them to the user. Mention this once.
- **Plannotator**: check with `command -v plannotator`. Used to review the archive plan. If absent, print the plan inline and ask for changes in chat. Mention this once.

## Process

### Confirm the change

Find the change in `docs/changes/<id>/`: the user names it, or ask. Read the documentation section of `AGENTS.md`, then `prd.md`, `design.md` and `spec-changes.md`. Work from an up-to-date default branch with a clean working tree; if the tree holds edits to the change, ask whether they are a rescope for this archive, and carry them into the first commit if so.

### Check the stories are done

Every story's acceptance criteria are ticked, and its tracker item, if it has one, is closed. For each story that is not done, ask the user whether it is still to be built or dropped.

- **Still to be built:** stop, and name `delta-implementation` for that story.
- **Dropped:** it goes into the rescope.

### Rescope

When stories are dropped, plan a rescope ([REFERENCE.md](REFERENCE.md#rescope)), so the archived change records what shipped: the dropped stories come out of `design.md`, and what only they delivered comes out of the PRD and `spec-changes.md`. The work they deferred goes to the product overview, as a later version under the non-goals or as a known limitation, and their glossary terms go with them. Their tracker items are closed as not planned.

### Check the spec changes

For each entry left in `spec-changes.md`, find whether the spec already has it ([REFERENCE.md](REFERENCE.md#applying-spec-changes)): ADDED and MODIFIED text present, REMOVED requirements absent, RENAMED headings renamed. An applied entry is left alone, so archiving twice changes nothing.

For each entry not applied, check the requirement's history since the change opened ([REFERENCE.md](REFERENCE.md#edits-from-outside-the-change)). If a commit from outside the change edited it, the entry is a **conflict**: it is reported with that commit's PR, and left unapplied for the author to reconcile, never written over the edit.

### Settle the decisions

Every `proposed` record whose Change row is this change ([REFERENCE.md](REFERENCE.md#decisions)):

- **Kept:** becomes `accepted`. If it supersedes an `accepted` record, that record becomes `superseded`, naming it.
- **Dropped,** because the user says so or its story was dropped: deleted. A proposal that never took effect is not history, and the change's git history keeps it.

### Draft the changelog

Write the entries for `## [Unreleased]` in `CHANGELOG.md`, following Keep a Changelog ([REFERENCE.md](REFERENCE.md#changelog)): one bullet per behavior a user or operator gains, loses or sees change, combining related entries. ADDED goes under Added, MODIFIED and RENAMED under Changed, REMOVED under Removed. When `spec-changes.md` has no entries, propose a bullet for each story outcome a user or operator would notice, or none.

### Review the plan, and wait

Present: any rescope, the entries already applied, the entries to apply, any conflict with its PR, each decision's new status, the changelog bullets, the archive path `docs/archive/YYYYMMDD-<id>/` dated today, and the tracker items to repoint.

- **Plannotator available:** write the plan to a file outside the repository and invoke the `plannotator-annotate` skill on it, then act on the annotations.
- **Otherwise:** print it inline and ask for changes.

Write nothing before the user approves. A Plannotator approval counts as that approval even when it arrives as a global comment (such as "approve"): proceed without asking again in chat. A conflict does not block the archive once the user approves archiving with it unresolved; it goes in the PR description.

### Write, one commit per step

On a new branch `archive-<id>` from the default branch, in this order, each commit passing the repository's checks:

1. **Rescope,** if there is one: the edits to the change folder and the product overview.
2. **Specs:** the remaining entries applied, as in the standard's spec-changes format.
3. **Decisions:** status changes and deletions.
4. **Changelog:** the approved bullets.
5. **Archive:** `git mv docs/changes/<id> docs/archive/YYYYMMDD-<id>`, then fix any link into the folder from outside it.

Skip a step with nothing to do. After the move, the archived folder is never edited.

### Open the PR and repoint the tracker

Open the PR ([REFERENCE.md](REFERENCE.md#the-pull-request)): "No behavior change", a reading guide of one line per commit, the entries it applied, and any conflict or dropped story. It closes the change's own tracker item, if there is one. Then repoint each of the change's tracker items at the archived folder ([REFERENCE.md](REFERENCE.md#tracker-items)).

### Finish

Report the PR, the entries applied, any conflict left to reconcile, the decisions settled, and the items repointed, noting that their links resolve once the PR merges. The change is closed. Name `delta-audit` as the periodic check that the docs still match the code, and do not run it.
