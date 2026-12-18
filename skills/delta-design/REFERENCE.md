# delta-design reference

## Decision records

The standard's Decisions section is the source of these rules.

- **File name:** `YYYYMMDD-<slug of the title>.md`, dated the day the record is written. Check that the name is unused.
- **Status `proposed`.** Proposed records are context, not rules, until `delta-archive` accepts them when the change closes.
- **Change row:** the change's plain id, not a path.
- **Supersedes row:** the full file name stem of the `accepted` record it replaces, if any. Never edit the record it supersedes; `delta-archive` changes that record's status.
- **Context:** what made the decision necessary, in this change.
- **Decision:** the decision stated plainly, with enough rationale to apply it, and no more.
- **Alternatives Considered:** the alternatives you and the user weighed, and why each lost. Never invent alternatives nobody considered.
- **Consequences:** what becomes easier, what becomes harder, and what is now ruled out.

## Stories

Write the work as the kinds of item a tracker holds, in the order they are built:

- **User story:** behavior a user gains. Most of a change is user stories.
- **Bug:** behavior that is wrong today and that this change fixes.
- **Chore:** work with no user-facing outcome of its own, such as tooling, an upgrade or a restructuring that a later story needs.

Cut each user story as a thin vertical slice (a tracer bullet). The term is guidance for you; it never appears in `design.md` or a tracker item.

- **It cuts through every layer** the change touches (schema, server, interface, tests, docs), not one layer at a time. A story that only adds a table or only adds a screen is horizontal; fold it into the story that first uses it, or, if it must land first, make it a chore and say which story needs it.
- **It is demoable or verifiable on its own,** once merged, with no later story.
- **It ships as one PR**, which also applies the spec-change entries it ships and updates `docs/architecture/` if it changes the structure.
- **At most about three days of one person's work.** A story bigger than that is broken down; a story much smaller than a day is usually part of another. The first is the thinnest path that proves the design end to end; later stories add the edge cases, errors and polish.
- **No file or function names** that later stories are likely to change. Do name durable things: route paths, schema shapes, model names.

Write each story as the design template shows for its type:

- **User story:** `### User story: <title>`, the title naming the outcome. Then the story in three lines, each ending in a backslash so formatters keep the breaks:

  ```markdown
  **As a** <role>\
  **I want to** <do something>\
  **So that** <outcome>
  ```

  Then a paragraph on what it accomplishes and what it leaves to later stories, and acceptance criteria.

- **Bug:** `### Bug: <title>`, the title naming the wrong behavior. Then what happens, what should happen, how to reproduce it, and acceptance criteria.
- **Chore:** `### Chore: <title>`. Then why it is needed, and acceptance criteria.

For every type, acceptance criteria go under their own `#### Acceptance Criteria` heading, as unticked checkboxes, ticked in the PR that meets them. Each states a functional outcome: what a user or another system can do or observe, and what the data holds. Never name a screen element (a sidebar entry, a button, a section, a toast's wording) or an implementation detail (a function, a table, a context); those belong in the spec's scenarios or in the code. List the `spec-changes.md` entries, by heading, that the story ships.

## Tracker items

The tracker is GitHub Issues when the git remote is on GitHub, unless the documentation section of `AGENTS.md` names another. For any other tracker, print the summaries and links instead.

The link to the change folder is its URL on the default branch, `https://github.com/<owner>/<repo>/tree/<default-branch>/docs/changes/<id>`. The change's own item is in the tracker item row of `prd.md`.

### GitHub Issues

Create one item per story, labelled by its type where the repository has labels for them (`enhancement` for a user story, `bug`, and a chore label if one exists):

```sh
gh issue create --title "<story title>" --label <type label> --body "<the user story, the bug's expected behavior, or the chore's reason>

A story of [docs/changes/<id>](<folder url>). Part of #<change item>."
```

Make it a sub-issue of the change's item. The API takes the story item's id, not its number:

```sh
id=$(gh api repos/<owner>/<repo>/issues/<story item> --jq .id)
gh api repos/<owner>/<repo>/issues/<change item>/sub_issues -F sub_issue_id="$id"
```

If the sub-issue call fails (the feature is unavailable on the repository), the "Part of" line is enough. Say so.

### No tracker

Print, for the user to file:

```text
<Type> for <id>: <story title>
Summary: <the user story, the bug's expected behavior, or the chore's reason>
Link: <folder url>
```
