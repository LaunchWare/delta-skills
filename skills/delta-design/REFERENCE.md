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

## Slices

Each slice is a tracer bullet:

- **It cuts through every layer** the change touches (schema, server, interface, tests, docs), not one layer at a time. A slice that only adds a table or only adds a screen is horizontal; fold it into the slice that first uses it.
- **It is demoable or verifiable on its own,** once merged, with no later slice.
- **It ships as one PR**, which also applies the spec-change entries it ships and updates `docs/architecture/` if it changes the structure.
- **Many thin slices beat a few thick ones.** The first slice is the thinnest path that proves the design end to end; later slices add the edge cases, errors and polish.
- **No file or function names** that later slices are likely to change. Do name durable things: route paths, schema shapes, model names.

Write each slice as:

- **Title:** the outcome, short.
- **Objective:** a user story, `As <role>, I can <do something>, so <outcome>.`
- **A paragraph** on what the functionality accomplishes and what it leaves to later slices.
- **Acceptance Criteria:** checkboxes, each one observable and free of implementation detail, unticked. They are ticked in the PR that meets them.
- **Spec changes applied:** the `spec-changes.md` entries, by heading, that this slice ships.

## Tracker items

The tracker is GitHub Issues when the git remote is on GitHub, unless the documentation section of `AGENTS.md` names another. For any other tracker, print the summaries and links instead.

The link to the change folder is its URL on the default branch, `https://github.com/<owner>/<repo>/tree/<default-branch>/docs/changes/<id>`. The change's own item is in the tracker item row of `prd.md`.

### GitHub Issues

Create one item per slice:

```sh
gh issue create --title "<slice title>" --body "<the slice's objective>

Slice <n> of [docs/changes/<id>](<folder url>). Part of #<change item>."
```

Make it a sub-issue of the change's item. The API takes the slice item's id, not its number:

```sh
id=$(gh api repos/<owner>/<repo>/issues/<slice item> --jq .id)
gh api repos/<owner>/<repo>/issues/<change item>/sub_issues -F sub_issue_id="$id"
```

If the sub-issue call fails (the feature is unavailable on the repository), the "Part of" line is enough. Say so.

### No tracker

Print, for the user to file:

```text
Slice <n> of <id>: <slice title>
Summary: <the slice's objective>
Link: <folder url>
```
