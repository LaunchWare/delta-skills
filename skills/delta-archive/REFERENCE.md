# delta-archive reference

## Rescope

A rescope edits the open change before it is archived, so the record says what shipped. It is planned with the user and lands as the first commit of the archive PR.

- **`design.md`:** remove each dropped story, its tracker item line with it, and any durable decision or decision link only it relied on. Keep the stories that shipped as they are.
- **`prd.md`:** remove the goals, requirements, users, hypotheses and features only the dropped stories delivered. Name the deferred work once under the non-scope ("What This Change Isn't"), saying it is deferred, so a reader of the archive knows it was cut and not forgotten.
- **`spec-changes.md`:** remove the entries only the dropped stories shipped. If none are left, say so in one line and why: what the change altered that a capability spec does not describe.
- **The product overview:** the deferred work goes under the non-goals as a later version, or under known limitations if a user meets the gap today. Remove glossary terms that named only the deferred work.
- **Tracker items:** close each dropped story's item as not planned, with a comment naming the change and where the deferred work is now recorded.

A dropped story's code, if any of it merged, is not removed by the archive. Ask the user, and if it must go, that is a direct change or a new change, not part of this PR.

## Applying spec changes

The entries are grouped by capability file, then by operation, each with its full text. A requirement's section runs from its `### Requirement: <Name>` heading to the next level-3 heading or the end of the file.

| Operation | Applied when | To apply |
| --- | --- | --- |
| ADDED | The spec has a requirement of that name with the entry's text | Append it at the end of `## Requirements`; create the file from the capability template if it does not exist |
| MODIFIED | The requirement's section equals the entry's text | Replace the section with the entry's text |
| REMOVED | The spec has no requirement of that name | Delete the section |
| RENAMED | The spec has the new name and not the old | Rename the heading |

Compare text ignoring whitespace and line wrapping. A section that has the entry's name but different text is not applied: check its history before treating it as left to apply.

A spec that has an ADDED requirement of that name with different text is the same case as an unapplied MODIFIED: check its history.

Report each entry as applied by a story (name the PR from `git log -S '<heading>' -- <spec>` when it is quick to find), applied by the archive, or a conflict.

## Edits from outside the change

The change opened with the commit that added its folder:

```sh
opened=$(git log --diff-filter=A --format=%H -- docs/changes/<id>/prd.md | tail -1)
```

List the commits since then that touched the spec and not the change folder:

```sh
spec=docs/product/capabilities/<name>.md
for c in $(git log --format=%H "$opened"..HEAD -- "$spec"); do
  git show --name-only --format= "$c" | grep -q '^docs/changes/<id>/' \
    || git log -1 --format='%h %s' "$c"
done
```

Story PRs always touch the change folder, since they tick acceptance criteria in `design.md`, and squash-merging makes each PR one commit. So each commit listed came from outside the change: a direct change, another change's story, or a hand edit. Read its diff of the spec (`git show <commit> -- "$spec"`) and check whether a hunk falls inside the requirement's section, under its old name or its new one. Only those are outside edits of the requirement. Its PR number is usually in its subject; otherwise `gh pr list --search <commit> --state merged`.

An outside edit makes an unapplied MODIFIED, REMOVED or RENAMED entry a conflict, and an ADDED entry whose name now exists with other text. Report the requirement, the commit and its PR, and what the entry would have done. Never apply over it: the author reconciles it in a later change or a direct change.

## Decisions

Find the change's records by their Change row:

```sh
grep -l -E '^\| Change +\| +`?<id>`? +\|' docs/decisions/*.md
```

Keep only those whose Status row is `proposed`.

- **Accept:** set Status to `accepted`. Change nothing else in the record; the Date row stays when the decision was made.
- **Supersede:** if an accepted record's Supersedes row names another record, set that record's Status to `superseded` and its Superseded by row to the accepting record's file name stem. Edit nothing else in it.
- **Delete:** a dropped proposal is deleted with `git rm`. Remove any link to it from the change's `design.md` in the rescope commit, and from any other doc in the decisions commit.

## Changelog

`CHANGELOG.md` follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Create it with the standard header if it does not exist:

```markdown
# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]
```

Add the bullets under `## [Unreleased]`, inside the existing `### Added`, `### Changed`, `### Removed` and `### Fixed` subsections or new ones in that order. A bug story's fix goes under Fixed.

Each bullet is one sentence a user or operator understands without the specs: what they can now do, or what now happens. Name the behavior, never the requirement heading, the change id or a file. Combine the entries that describe one behavior into one bullet. Match the tone of the bullets already there.

## The pull request

Title: `Archive <id>`. Body:

```markdown
Closes the `<id>` change: [docs/archive/YYYYMMDD-<id>](<link to the folder on the branch>).

No behavior change.

## Reading guide

1. <commit subject>: <what it changes>
2. ...

## Spec changes

- Applied by stories: <entries, or none>
- Applied here: <entries, or none>
- Conflicts, left unapplied: <requirement, the outside PR, and what the entry would have done; or none>

## Scope

<Dropped stories and where the deferred work is now recorded; or "Every story shipped.">

Closes #<the change's own tracker item>
```

Leave out the `Closes` line if the change has no tracker item, and the Scope section's dropped stories if none were dropped.

## Tracker items

The change's items are the change's own item (the PRD's Tracker item row) and each story's (its tracker item line in `design.md`). The new link is the archived folder on the default branch, `https://github.com/<owner>/<repo>/tree/<default-branch>/docs/archive/YYYYMMDD-<id>`, which resolves once the PR merges.

### GitHub Issues

Confirm the target first: `gh repo view --json nameWithOwner`. For each item, replace the change folder's link in its body, keeping everything else:

```sh
body=$(gh issue view <n> --json body --jq .body)
printf '%s' "$body" | sed 's#docs/changes/<id>#docs/archive/YYYYMMDD-<id>#g' \
  | gh issue edit <n> --body-file -
```

Check the result with `gh issue view <n>`. An item with no link to the change folder gets a last line, `Archived: [docs/archive/YYYYMMDD-<id>](<url>)`. Closed items are edited the same way, and stay closed.

### No tracker

Print, for the user to update:

```text
<item>: link to <new url> instead of <old url>
```
