# delta-requirements reference

## The interview

Cover each of these before writing. Skip a question the tracker item or the living layer already answers, and say that you did.

- **The problem:** what happens today, who meets it, and how often. Confirm it in the code.
- **The people it serves:** each role's functional job, and the social or emotional one. Include administrators and other systems.
- **What success looks like:** an observable outcome for each goal, which becomes a hypothesis with a measure. A goal with no measure is a wish; ask for one.
- **Scope:** what the change must do, and the constraints on it (technology, compatibility, data already written).
- **Non-scope:** what it deliberately won't do. Ask directly; users rarely volunteer it.
- **Behavior at the edges:** empty states, errors, configuration the user has not set, data written by older versions, concurrent use. Each answer is a scenario.
- **Effect on existing requirements:** which requirements in the capability specs change, and which stay as they are. Read each one; don't work from memory of it.
- **Launch:** which features are needed for launch and which can follow.
- **Milestones:** the tangible results that show each stage is done.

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

## Language

The glossary in `docs/product/overview.md` is the project's vocabulary. Use it in the interview, the PRD and every requirement.

- **A conflicting word:** "The glossary defines a customer as an organization, but you seem to mean a person who signs in. Which is it?"
- **A vague or overloaded word:** propose one precise term. "By account, do you mean the customer or the user who signs in?"
- **A word the glossary lists to avoid:** use the glossary's term instead, and point it out once.
- **A new concept:** agree its term with the user, define it in one or two sentences with the synonyms to avoid, and list it in the PRD as a new term for the story that introduces it.

## Writing spec-changes.md

The standard's spec-changes.md section is the source of these rules.

- **Grouped by capability file**, `## capabilities/<name>.md`, then by operation. A capability file that does not exist yet is created by its ADDED entries; choose its name by what a user relies on, not by package.
- **ADDED** entries carry the full requirement as it will appear in the spec: a first paragraph with SHALL or SHALL NOT, then at least one `#### Scenario:` with Given, When and Then bullets. The name is unique within its capability file.
- **MODIFIED** entries carry the complete replacement text, never a description of the difference. The name matches the existing `### Requirement:` heading exactly; copy it from the spec.
- **REMOVED** entries give a reason. **RENAMED** entries give the old and new names, and are followed by a MODIFIED entry under the new name if the text changes too.
- **One behavior per requirement.** A requirement that needs "and" to state two behaviors is two requirements.
- **Scenarios are concrete.** Use the product's own vocabulary and real values ("a vault whose statuses are open, in-progress and done"), not placeholders.
- **What, not how.** No module, table or route names unless a user or another system relies on them.

## Tracker items

The tracker is GitHub Issues when the git remote is on GitHub, unless the documentation section of `AGENTS.md` names another. For any other tracker, print the summaries and links instead.

The link to the change folder is its URL on the default branch, `https://github.com/<owner>/<repo>/tree/<default-branch>/docs/changes/<id>`. It resolves once the change's PR merges.

### GitHub Issues

Before creating or editing an item, confirm the target: `gh repo view --json nameWithOwner`. In a fork, `gh` can default to the upstream repository; if the target is not the user's repository, ask first.

Find an existing item:

```sh
gh issue list --state open --search "<words from the problem>" --json number,title,url
gh issue view <number> --json title,body,comments
```

Link an existing item by adding a line to the end of its body, keeping the rest:

```sh
gh issue view <number> --json body --jq .body > body.md
printf '\nChange: [docs/changes/<id>](<folder url>)\n' >> body.md
gh issue edit <number> --body-file body.md
```

Create an item when none exists:

```sh
gh issue create --title "<the outcome, in the user's words>" --body "<one-paragraph summary>

Change: [docs/changes/<id>](<folder url>)"
```

### No tracker

Print, for the user to file or update:

```text
Tracker item for <id>
Title: <the outcome, in the user's words>
Summary: <one paragraph>
Link: <folder url>
```
