# Design: First Skills

> Change: `first-skills`. PRD: [prd.md](prd.md). Spec changes: [spec-changes.md](spec-changes.md).

## Durable Decisions

- **Skill layout:** `skills/delta-<stage>/SKILL.md`, with bundled references and scripts beside it. Directory name and skill name are the same.
- **Skill descriptions** state the skill's position in the lifecycle and which skill comes before and after it ([skills named by lifecycle stage](../../decisions/20261218-skills-named-by-lifecycle-stage.md)).
- **Templates** are read from this repository's `templates/` when available, and each skill bundles a copy as a fallback so it works when installed alone.
- **Deterministic tooling** (the Tier 1 lint, a script that applies spec changes) lives in its own repository, not here, and is deferred to a later change ([decision](../../decisions/20261218-deterministic-tooling-outside-the-skills-repository.md)). Until then the skills apply spec changes themselves, as plain markdown edits ([plain markdown, not the OpenSpec CLI](../../decisions/20261218-plain-markdown-not-the-openspec-cli.md)).
- **Markdown** in this repository is formatted by Prettier, one paragraph per line, and checked by markdownlint, both run by `pnpm check` locally and in CI ([decision](../../decisions/20261218-prettier-and-markdownlint-one-paragraph-per-line.md)).
- **Story PRs** are ordered vertical commits within a size budget, reviewed first by an agent and then by a person ([decision](../../decisions/20261218-story-prs-are-ordered-vertical-commits.md)).
- **Archiving** records what shipped: dropped stories are rescoped out of the change before it moves, and dropped proposed decisions are deleted ([decision](../../decisions/20261228-the-archive-records-what-shipped.md)).
- **Installation** is with Vercel's `skills` CLI, run with pnpm, and nothing depends on it ([decision](../../decisions/20261218-installed-with-the-skills-cli-not-as-a-dependency.md)). The migrated skills are removed from ai-skills once their delta-* replacements are installed.

## Stories

### User story: Onboard nextnotes

**Blocked by:** none.

**As a** developer running the lifecycle by hand\
**I want to** run `delta-onboarding` on nextnotes and get a living layer\
**So that** a PRD and eight software design documents, written one change at a time, stop being the only description of the system

The skill reads the code and the existing documents, proposes the living layer for review, then writes it. nextnotes has a longer history of shipped work than any other candidate, so it tests what a single design document cannot: documents that overlap, later ones that revise earlier ones, and a mix of shipped and planned work. Current behavior becomes capability specs and the architecture overview, settled choices become accepted decisions, unbuilt work becomes an open change, and the old documents are archived.

#### Acceptance Criteria

- [x] nextnotes has `docs/product`, `docs/architecture` and `docs/decisions`, and an open change for any planned work
- [x] The old PRD and design documents are in `docs/archive/`, unchanged
- [x] nextnotes' `AGENTS.md` has the documentation section
- [x] Dan reviewed the proposed split before it was written

The work is nextnotes PR #139. The run also changed the standard (0.2 to 0.4) and the skill; the frictions behind each change are in the commit history of this change.

### User story: Requirements and design

**Blocked by:** none.

**As a** developer running the lifecycle by hand\
**I want to** shape a change into a PRD, spec changes and a design of user stories, bugs and chores inside `docs/changes/<id>/`\
**So that** product folks and the tracker see the work in the terms they already use

Migrates `write-prd` to `delta-requirements` and `prd-to-sdd` to `delta-design`, writing to the change folder and creating tracking items through the GitHub adapter (or printing them).

Both skills are run by hand on one real nextnotes change: which status counts as waiting on a stock vault, found during onboarding and recorded there as a known limitation. Its tracker item is filed before the change folder exists, as the standard allows for work still being shaped, so `delta-requirements` is tested on linking an existing item rather than creating one. `delta-design` writes a Target Design section only if the change alters nextnotes' structure.

#### Acceptance Criteria

- [x] Both skills write only inside `docs/changes/<id>/` and `docs/decisions/`, except for removing a known limitation the change plans to fix
- [ ] `delta-design` creates `proposed` decision records for durable decisions
- [x] Tracker items link back to the change folder
- [x] `delta-requirements` links an existing tracker item instead of filing a second one
- [x] Opening the change removes the known limitation it plans to fix from the product overview, since a known limitation is one no change plans

### User story: Stories sized for review

**Blocked by:** Requirements and design.

**As a** developer, or a senior collaborator, reviewing a story's PR\
**I want to** receive PRs small enough to read as one piece\
**So that** I can connect the dots across a story without a guide to regroup it

Building with an agent produced story PRs too large to review coherently. This story settles the rules ([decision](../../decisions/20261218-story-prs-are-ordered-vertical-commits.md)) and puts them in the standard (0.6), the PR template and `delta-design`'s sizing. It replaces one "Implementation and review" story with itself and the three that follow, since that story was itself past the budget.

#### Acceptance Criteria

- [x] The standard defines the story size budget, the structure of a story PR, and the two review stages
- [x] `delta-design` sizes stories by changed source lines as well as days, and splits them along behavior
- [x] A story PR's description has a template

**Spec changes applied:** Stories Sized for Review; MODIFIED A Template for Each Document Type.

### User story: Implementation

**Blocked by:** Stories sized for review.

**As a** developer running the lifecycle by hand\
**I want to** build a story as a PR of ordered commits that carries its doc updates\
**So that** the living docs stay true and a reviewer can read the PR in order

Migrates `do-work` to `delta-implementation`. Its plan proposes the commits before any code, checks the size budget, and builds test-first; the PR applies the story's spec changes, ticks the criteria it meets, and has a short description from the template. It ends by naming `delta-agent-review`, run in a clean context.

#### Acceptance Criteria

- [x] `delta-implementation` treats the living-doc update, and ticking the criteria the PR meets, as part of done
- [x] Its plan lists the PR's commits in order, each with the criteria it meets, before any code is written
- [x] A plan over the size budget sends the story back to be split

**Spec changes applied:** Story PRs Update the Living Docs; Story PRs Read in Order.

### User story: Agent and human review

**Blocked by:** Stories sized for review.

**As a** developer, or a senior collaborator, reviewing a story's PR\
**I want to** have an agent review it first, then be guided through it\
**So that** my review is spent on intent and invariants, not on mechanics or finding my way

Migrates `pr-review` to `delta-agent-review` and adds `delta-human-review`, which generates a reading guide for large PRs and opens it in Plannotator when it is installed.

#### Acceptance Criteria

- [x] `delta-agent-review` reports undocumented behavior changes, security and coherence problems as findings, privately to the author
- [x] `delta-human-review` generates a reading guide mapping commits to acceptance criteria for a large PR
- [x] `delta-human-review` says when no agent review ran

**Spec changes applied:** Agent Review From a Clean Context; Guided Human Review.

### User story: Direct changes

**Blocked by:** none.

**As a** developer making a small, well-understood behavior change\
**I want to** ship it as one PR that edits the living docs directly, with no change folder\
**So that** a two-line change does not need a PRD and a design, and the specs still stay true

The standard exempts only refactors from the change lifecycle, so a small behavior change, such as making Plannotator bind to the LAN by default in the dotfiles, needs a PRD and a design. This story adds a direct path, settled in an interview against how Rust's RFC process, Kiro, Spec Kit and OpenSpec handle small changes ([decision](../../decisions/20261218-direct-changes-skip-the-change-folder.md)). A change takes it only when it passes a checklist, and when in doubt it opens a change. `delta-implementation` runs the check when a request names no story; the review skills read a direct PR's criteria from its description, and the agent review reports a direct PR that fails the check.

#### Acceptance Criteria

- [x] The standard defines a direct change: the eligibility checklist, the decision record for a security or privacy trade-off, the changelog entry, and the rule for a requirement an open change also edits
- [x] `delta-implementation` checks a request that names no story against the checklist, builds it as a direct change when it passes, and hands off to `delta-requirements`, saying which item failed, when it does not
- [x] A direct PR edits the capability spec, adds a `CHANGELOG.md` entry, and states its acceptance criteria in its description
- [x] `delta-agent-review` reviews a direct PR against the criteria in its description and reports one that fails the checklist

**Spec changes:** ADDED Direct Changes; MODIFIED (in this change) Agent Review From a Clean Context.

### User story: Archive

**Blocked by:** Implementation, Agent and human review.

**As a** developer running the lifecycle by hand\
**I want to** close a change\
**So that** the living layer, decisions and changelog are brought up to date

Adds `delta-archive`, which applies the remaining spec changes itself.

#### Acceptance Criteria

- [ ] Applying spec changes is idempotent: entries already in the spec are left alone
- [ ] `CHANGELOG.md` entries are written from the spec changes, following Keep a Changelog
- [ ] An entry whose requirement a PR outside the change edited after the change opened is reported and left unapplied, not written over the edit
- [ ] The folder moves to `docs/archive/YYYYMMDD-<id>/`, and its tracker items point there
- [ ] A dropped story comes out of the change before it is archived, and its deferred work is recorded in the product overview

### User story: Discovery and audit

**Blocked by:** none.

**As a** developer running the lifecycle by hand\
**I want to** shape an idea before it is a change, and check the docs against the code from time to time\
**So that** the lifecycle has a front door and a periodic check

Migrates `architectural-interview` to `delta-discovery` and the drift part of `improve-architecture` to `delta-audit`.

#### Acceptance Criteria

- [ ] `delta-discovery` works outside a change and creates a change folder only when asked
- [ ] `delta-audit` reports requirements and architecture statements the code contradicts
