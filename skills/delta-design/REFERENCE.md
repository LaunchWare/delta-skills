# delta-design reference

## Asking in rounds

Treat the open questions as a tree: each decision unlocks the ones that hang off it. The **frontier** is every question whose prerequisites are already settled, the ones you can ask now without guessing at answers you haven't heard.

- **Ask the whole frontier in one round.** Number each question, give it a short bold title, and put your recommended answer under it, worded so that "yes" accepts it. Then wait.
- **Recompute after each round.** Answers settle branches and open new ones. A question that depends on another still open belongs to a later round, not this one.
- **Facts are yours to find; decisions are the user's.** Never ask the user something the code, the docs, the tracker or the git history can answer: look it up, with a helper agent if the search is wide. Put every decision to the user, even when you are confident of the answer.
- **Skip what is already settled** in the conversation, the tracker item or the living layer, and say that you did.
- **Done when the frontier is empty:** every branch visited, every fact looked up, nothing silently assumed. Confirm with the user that you share an understanding before writing anything.

```text
1. **<Question title>**: <the question, with the options where there are several>
   Recommended: <your answer>
```

## Target Design

The test of a design: a reviewer can find a wrong table, a missing permission check or an unsafe rollout by reading it, and two people building from it would create the same tables and the same access rules. Depth follows risk: a new table holding members' files gets every topic in full, a changed label gets a sentence.

| Topic | Include it when the change | It must answer |
| :-- | :-- | :-- |
| Components and Flow | adds a component, a job or an external service, or a request crosses three or more parts | What calls what, in which order, and what is stored at each step |
| Data Model | adds or changes a table, column, file layout or stored format | Every new or changed column with its type and whether it can be empty; keys, uniqueness and checks; an index for each new query; what deleting each parent does; the migration and any backfill; the states a row moves through, what moves it and who may |
| Interfaces | adds or changes a route, procedure, event, job or file others read | Who may call it, what it takes and returns, when it refuses, and whether existing callers keep working |
| Security and Privacy | always | The questions below |
| Failure and Concurrency | has a step that can fail halfway, run twice or race another | What the user sees, what is retried, what makes a repeat safe, and what is locked or unique |
| Scale and Limits | stores or lists something that grows, or adds a job whose work grows with it | How many to expect and where that number comes from, what breaks first at ten times that, which lists are paged, and each limit enforced |
| Rollout | needs an order, a flag, a backfill, new infrastructure or a client release | Deploy order, old clients, what to watch and how to turn it off |
| Risks and Dependencies | rests on something unproven, or waits for another change, a decision or a person | How to find out early and the fallback; which stories wait, and for what |

- **Diagram the data model** with a mermaid `erDiagram`: the new and changed tables with their columns, and the existing tables they join, by name only. The table under it holds what the diagram cannot show.
- **Give numbers, not adjectives.** "Small enough to need no index" can't be checked; "up to 500 resources in a hub" can. An estimate is fine when it says what it rests on.
- **Prove the riskiest part first.** A risk that could undo the design is tested by the first story it affects, or before the breakdown is approved.
- **Leave out what lives elsewhere:** alternatives are in the decision records, how the change is tested is in the test seams and acceptance criteria, and screens and wording are in the PRD's mockups and the spec's scenarios.
- **Say it once.** A durable decision is one line that points to the section with the detail. The behavior is in `spec-changes.md`; the design says how it is met.
- **Durable detail only.** Name tables, columns, routes, procedures, roles, limits and queues. Leave out file and function names, and code beyond a schema or a contract.
- **Follow the system that exists.** Where the design departs from how neighboring code does it, say so and why.

### Security and privacy questions

Answer each that applies, from the code and not from memory:

- **Access:** for each operation, who may do it, who may not, and which server check enforces it? Can someone reach another organization's or person's data by changing an id? When access is taken away, what still works, and for how long?
- **Untrusted input:** what is the limit on size, type and count, and who checks the content is what it claims to be? Where is it later shown, opened or run?
- **Links and files:** who can open one, for how long, and what does a copied link give away?
- **Sensitive data:** what personal data is stored, logged, sent to another service or put in a push or an email? How long is it kept, and what does deleting the account do to it?
- **Abuse:** what could a signed-in person do repeatedly or at scale, and what stops them?
- **Secrets and infrastructure:** what new permission or secret is needed, and is it the least that works?

A risk left open is written down with the reason, and the user agrees to it.

## Decision records

### When a decision deserves a record

All three must be true:

1. **Hard to reverse:** changing your mind later has a real cost.
2. **Surprising without context:** a future reader, looking at the code, would wonder why it was done this way.
3. **The result of a real trade-off:** there were genuine alternatives, and one was chosen for specific reasons.

If any is missing, the decision is a line in `design.md`. If you can't tell whether one holds, ask the user, with your reasoning.

Decisions that usually qualify:

- **Architectural shape:** how the system is divided, and how its parts communicate.
- **Technology that carries lock-in:** a database, a message bus, an authentication provider, a deployment target. Not every library: the ones that would take months to replace.
- **Boundaries and scope:** which part owns which data, and what is deliberately not done. The noes are as valuable as the yeses.
- **Deliberate deviations from the obvious path:** anything a reasonable reader would assume was done the other way, so nobody "fixes" it.
- **Constraints the code doesn't show:** compliance, a partner's contract, a performance budget.
- **Non-obvious rejections:** an alternative someone will propose again unless the reason it lost is written down.

When a decision contradicts an `accepted` record, say so explicitly ("contradicts `<record>`, worth reopening because …"), and only supersede it with the user's agreement.

### Writing the record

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
- **Small enough to review as one piece:** at most about three days of one person's work, small enough for an agent to build in one session, and about 500 changed lines of source, never more than 600. Tests, docs, lockfiles and generated files don't count. Estimate the lines from the code the story touches, and give the estimate when you present the breakdown. A story bigger than that is broken down; a story much smaller than a day is usually part of another.
- **Split along behavior, never by layer.** The first story is the thinnest path that proves the design end to end; later stories add the edge cases, errors and polish, each still end to end.
- **Stories that touch the same files block one another,** so they merge in turn instead of conflicting.
- **Prefactor first.** Make the change easy, then make the easy change: restructuring that later stories need goes first, as chores they are blocked by.
- **Blocked by** names the stories that must merge first, and only those that genuinely gate it. Stories with no blocker between them can be built in parallel.
- **No file or function names** that later stories are likely to change. Do name durable things: route paths, schema shapes, model names.

**Wide refactors are the exception to vertical cutting.** One mechanical change whose blast radius spans the codebase (renaming a column, retyping a shared type) breaks every caller at once, so no vertical story can land green. Sequence it as expand–contract chores: first add the new form beside the old; then migrate callers in batches sized by blast radius (per package or directory), each blocked by the expand; then delete the old form, blocked by every batch.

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

Before the first item, confirm the target: `gh repo view --json nameWithOwner`. In a fork, `gh` can default to the upstream repository; if the target is not the user's repository, ask before creating anything. Never edit the change's own item here.

Create the items blockers first, one per story, labelled by its type where the repository has labels for them (`enhancement` for a user story, `bug`, and a chore label if one exists). With `gh` 2.94 or later (`gh --version`), one call makes it a sub-issue of the change's item and sets its native blocking links:

```sh
gh issue create --title "<story title>" --label <type label> \
  --parent <change item> --blocked-by <item>,<item> \
  --body "<the user story, the bug's expected behavior, or the chore's reason>

A story of [docs/changes/<id>](<folder url>)."
```

Leave out `--blocked-by` for a story nothing blocks.

With an older `gh`, use the API, which takes an item's database id rather than its number:

```sh
id() { gh api repos/<owner>/<repo>/issues/"$1" --jq .id; }
gh api --method POST repos/<owner>/<repo>/issues/<change item>/sub_issues -F sub_issue_id="$(id <story item>)"
gh api --method POST repos/<owner>/<repo>/issues/<story item>/dependencies/blocked_by -F issue_id="$(id <blocker>)"
```

Where sub-issues or dependencies are unavailable on the repository, put `Part of #<change item>` and `Blocked by: #<n>, #<n>` at the top of the body instead, and say so.

### No tracker

Print, for the user to file, blockers first:

```text
<Type> for <id>: <story title>
Blocked by: <stories, or none>
Summary: <the user story, the bug's expected behavior, or the chore's reason>
Link: <folder url>
```
