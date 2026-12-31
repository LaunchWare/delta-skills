---
name: delta-design
description: Step 3 of the Delta change lifecycle, after delta-requirements and before delta-implementation. Turns an agreed PRD in docs/changes/<id>/ into design.md (durable decisions; a target design with the data model, interfaces, security and rollout; and the user stories, bugs and chores that deliver it, each with acceptance criteria), writes proposed decision records to docs/decisions/, refines spec-changes.md, and creates one tracker item per story. Use when the user wants to design a change, break a PRD into user stories, slices, phases or tracer bullets, or plan the implementation of a change in a repository that follows the Delta Documentation Standard.
---

# delta-design

Turns an agreed change into a plan to build it: `docs/changes/<id>/design.md`, a `proposed` decision record for each durable decision, and the stories (user stories, bugs and chores) that `delta-implementation` builds one PR at a time. Stories are the unit product people and trackers already use; never call them slices in anything this skill writes.

**Write scope.** This skill writes only inside `docs/changes/<id>/` and new `proposed` records in `docs/decisions/`. It never edits the living layer or an existing decision record. It writes nothing to the tracker beyond summaries and links.

## Prerequisites

### Optional

- **Plannotator**: check with `command -v plannotator`. Used to review the design and the story breakdown. If absent, print them inline and ask for changes in chat. Mention this once.
- **`gh`, authenticated**: check with `gh auth status`. Used to create the stories' tracker items and open the PR when the tracker is GitHub Issues. If absent, print the items' summaries and links, and leave the PR to the user. Mention this once.

## Templates

Read templates from the delta-skills repository's `templates/` if it is the working directory or the user names its location. Otherwise use the copies in this skill's `templates/` directory. Never invent a format a template already defines.

## Process

### Confirm the change

Find the change in `docs/changes/<id>/`: the user names it, or it is the only open change, or ask. Read `prd.md` and `spec-changes.md`. If the PRD's status is `draft`, or there is no PRD, stop and name `delta-requirements`. Continue on the change's branch if it has one.

### Explore

Read `docs/architecture/overview.md`, the `accepted` decisions in the area, the capability specs the spec changes touch, and the code they describe. `accepted` decisions bind the design; where the design must break one, that is a new decision that supersedes it, and the user must agree to it.

### Settle the durable decisions

Before breaking the work down, list the decisions every story will rely on and that are unlikely to change while it is built: route paths, schema shapes, model names, who may do what and where that is enforced, contracts with other systems, where new code lives, and the **test seams**: the interfaces the change is tested through, preferring seams that exist, as few and as high as possible (ideally one). Settle them with the user in rounds ([REFERENCE.md](REFERENCE.md#asking-in-rounds)), each question with your recommendation and the alternatives you weighed.

Only a consequential decision becomes a record ([REFERENCE.md](REFERENCE.md#decision-records)): one that is hard to reverse, would surprise a future reader without its context, and came from a real trade-off between alternatives, all three, and that no `accepted` record already makes. Everything else, including product choices the spec changes already state, stays a line in `design.md`. When a decision's consequence is unclear, ask the user whether it deserves a record, with your reasoning; never settle it by default either way.

### Draft the Target Design

Write the system as it will be, one section for each topic the change touches: components and flow, data model, interfaces, security and privacy, failure and concurrency, scale and limits, rollout, risks and dependencies. [REFERENCE.md](REFERENCE.md#target-design) says when each applies and what it must answer. Security and Privacy is in every design. Tell the user which topics you left out, and why.

Read the code each section describes before writing it: the existing schema, the authorization checks and the neighboring interfaces. A question the draft raises that is a decision goes to the user in another round.

### Review the design, and wait

Present the durable decisions, the Target Design and the draft decision records before breaking the work down: stories cut from a design nobody has read are cut again. Use Plannotator or chat as in [Review the breakdown](#review-the-breakdown-and-wait), with the same rule for what counts as approval, and iterate until the user approves.

### Draft the stories

Break the change into user stories, bugs and chores with the rules in [REFERENCE.md](REFERENCE.md#stories), and give each the stories that block it. Look first for prefactoring that makes the change easy, and put it first as chores. Every `spec-changes.md` entry is shipped by exactly one story, and every new glossary term the PRD lists is assigned to the story that introduces it.

### Review the breakdown, and wait

Present the breakdown in build order: each story's type and title, its estimated size in changed source lines, what blocks it, its user story (or a bug's expected behavior, or a chore's reason), and the spec-change entries it ships. Ask whether the granularity is right, whether each blocker genuinely gates the story, and whether any story should be merged or split.

- **Plannotator available:** write the breakdown to a file outside the repository and invoke the `plannotator-annotate` skill on it, then act on the annotations.
- **Otherwise:** print it inline and ask for changes.

Iterate until the user approves. A Plannotator approval counts as that approval even when it arrives as a global comment (such as "approve"): proceed without asking again in chat. Write no file before approval.

### Write

1. **Decision records:** `docs/decisions/YYYYMMDD-<title>.md` from `templates/decision.md`, dated today, status `proposed`, `Change` set to the change id.
2. **`docs/changes/<id>/design.md`** from `templates/design.md`: the durable decisions, each linking its record; the approved Target Design; the approved stories under `## Stories`, each headed by its type, with what blocks it, unticked acceptance criteria and the spec-change entries each ships. Leave each story's tracker item line for the next step.
3. **`spec-changes.md`:** revise it where the design settled something the requirements left open, or found a requirement that needs to change. Tell the user what changed and why; the PRD's agreement covered the earlier version.

### Create the stories' tracker items

One item per story, of the matching type where the tracker has types, following [REFERENCE.md](REFERENCE.md#tracker-items), each linked to the change folder and, where the tracker supports it, a sub-item of the change's item. Create them blockers first, so each item's blocking links can name real items, and use the tracker's own blocking links where it has them. Write each item into its story's tracker item line. With no tracker or no `gh`, print them.

### Hand off

Commit the design, the decision records and any spec-change revisions on the change's branch, then open one PR for the change's planning (with what `delta-requirements` committed), stating "No behavior change". Name `delta-implementation` as the next step once the PR merges, starting with any story that nothing blocks.
