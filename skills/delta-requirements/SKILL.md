---
name: delta-requirements
description: Step 2 of the Delta change lifecycle, after delta-discovery and before delta-design. Shapes an understood problem into a change folder, docs/changes/<id>/, holding a PRD and a first spec-changes.md of SHALL requirements with scenarios, and links the change's tracker item (finding an existing one before creating one). Use when the user wants to write a PRD, define requirements, start or open a change, or turn a tracker item or known limitation into planned work in a repository that follows the Delta Documentation Standard.
---

# delta-requirements

Turns a problem the user understands into a change: `docs/changes/<id>/prd.md` (why and what) and `spec-changes.md` (the exact requirements the change adds to or alters in the capability specs). How it will be built is left to `delta-design`.

**Write scope.** This skill writes only inside `docs/changes/<id>/`, with one exception: when the change plans to fix a known limitation, it deletes that limitation from `docs/product/overview.md`, because a known limitation is one no change plans. It writes nothing to the tracker beyond a summary and a link.

## Prerequisites

### Optional

- **`gh`, authenticated**: check with `gh auth status`. Used to find, link and create the change's tracker item when the tracker is GitHub Issues. If absent, or the tracker is not one this skill has steps for, print the item's summary and link for the user to file or update. Mention this once.

## Templates

Read templates from the delta-skills repository's `templates/` if it is the working directory or the user names its location. Otherwise use the copies in this skill's `templates/` directory. Never invent a format a template already defines.

## Process

### Read the living layer

Read the documentation section of `AGENTS.md` first: it names the standard's version, any paths that differ from the standard's defaults, and the tracker if it is not the git remote's. Then read `docs/product/overview.md`, the capability specs the problem touches, `docs/architecture/overview.md`, and the `accepted` decisions in the area. List `docs/changes/` and say if an open change already covers part of the problem.

If the repository has no living layer, stop and name `delta-onboarding`.

### Find the tracker item

Ask whether the work already has a tracker item, and search the tracker for one ([REFERENCE.md](REFERENCE.md#tracker-items)). A tracker item may exist before its change, stating only the problem. When one exists, read it and its discussion: it is input to the interview, not a decision already made. Never file a second item for the same problem.

Also check the product overview's known limitations: if one describes this problem, the change plans to fix it.

### Interview

Interview the user until the problem, the people it serves and the boundaries are clear, covering the checklist in [REFERENCE.md](REFERENCE.md#the-interview). Ask in rounds, each round every question you can ask now, with your recommended answers ([REFERENCE.md](REFERENCE.md#asking-in-rounds)).

- Check every claim about current behavior against the code and the capability specs before relying on it. Where they disagree, say so: a spec the code contradicts is drift for `delta-audit`, or a fix inside this change if the user wants one.
- Hold the language to the glossary in `docs/product/overview.md` ([REFERENCE.md](REFERENCE.md#language)). When the user's word conflicts with it, or is vague or overloaded, say so and propose the precise term.
- Test the boundaries with concrete scenarios you invent: the edge cases that force a choice between two readings. Each answer becomes a scenario in `spec-changes.md`.
- Resolve each fork before moving on. A question left open is either answered or written into the PRD as an open question, never silently assumed.
- Stay on why and what. When the conversation reaches how (modules, schemas, routes), note it for `delta-design` and move on.

### Choose the change id

A short slug naming the outcome, such as `saved-searches`. It must not match a folder in `docs/changes/` or the end of one in `docs/archive/`. Confirm it with the user. A tracker id goes inside `prd.md`, never in the folder name.

### Write the change

Work on a new branch, named as `AGENTS.md` says branches are named (for an issue, usually by its tracker id), or after the change id if it says nothing. Then write:

1. **`docs/changes/<id>/prd.md`** from `templates/prd.md`, status `draft`. Fill in the tracker item row. Mark each feature as needed for launch or after launch. Leave out template sections that have nothing to say rather than filling them with placeholders, except the Goals, scope and Milestones sections, which every PRD has.
2. **`docs/changes/<id>/spec-changes.md`** from `templates/spec-changes.md`, with the rules in [REFERENCE.md](REFERENCE.md#writing-spec-changes). Every feature in the PRD is covered by at least one entry, and every entry traces to a feature.
3. **The known limitation**, if the change plans to fix one: delete its bullet from `docs/product/overview.md`, and name it in the PRD's Goals and Context. If none are left, write "None recorded." under the heading.

Format the files with the repository's own markdown formatter and linter, if it has them, and match how its existing docs are written.

New domain terms are added to the overview's glossary by the story PR that introduces them, not now. List them in the PRD so `delta-design` can assign them to a story.

### Agree

Show the user the PRD and the spec changes, as files or inline. Revise until they agree, then set the status to `agreed`. `delta-design` starts from an agreed PRD.

### Link the tracker item

Following [REFERENCE.md](REFERENCE.md#tracker-items):

- **Existing item:** add the link to the change folder to it. Leave its statement of the problem as it is.
- **No item:** create one with a one-paragraph summary and the link, and nothing else from the PRD.
- **No tracker or no `gh`:** print the summary and link.

Record the item in the PRD's tracker item row.

### Hand off

Commit the change folder (and the overview edit, if any) on the branch. `delta-design` continues on the same branch, and the change's PRD, design and decisions go up together in one PR with no behavior change. Name `delta-design` as the next step.
