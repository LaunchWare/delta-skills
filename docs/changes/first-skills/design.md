# Design: First Skills

> Change: `first-skills`. PRD: [prd.md](prd.md). Spec changes: [spec-changes.md](spec-changes.md).

## Durable Decisions

- **Skill layout:** `skills/delta-<stage>/SKILL.md`, with bundled references and scripts beside it. Directory name and skill name are the same.
- **Skill descriptions** state the skill's position in the lifecycle and which skill comes before and after it ([skills named by lifecycle stage](../../decisions/20261218-skills-named-by-lifecycle-stage.md)).
- **Templates** are read from this repository's `templates/` when available, and each skill bundles a copy as a fallback so it works when installed alone.
- **Deterministic steps** (the lint, applying spec changes) are scripts in `scripts/`, called by the skills and later by delta-v ([plain markdown, not the OpenSpec CLI](../../decisions/20261218-plain-markdown-not-the-openspec-cli.md)).
- **Markdown** in this repository is formatted by Prettier, one paragraph per line, and checked by markdownlint, both run by `pnpm check` locally and in CI ([decision](../../decisions/20261218-prettier-and-markdownlint-one-paragraph-per-line.md)).
- **Installation** uses the same `skills` CLI setup as [ai-skills](https://github.com/dpickett/ai-skills). The migrated skills are removed from ai-skills once their delta-* replacements are installed.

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

### User story: Implementation and review

**Blocked by:** Requirements and design.

**As a** developer running the lifecycle by hand\
**I want to** have each story's PR carry its doc updates\
**So that** the living docs stay true, with review flagging the PRs that don't

Migrates `do-work` to `delta-implementation` and `pr-review` to `delta-review`, and adds the Tier 1 lint with a CI step in nextnotes.

The lint is built as markdownlint custom rules beside this repository's markdownlint config, so `pnpm check` runs it here and an adopting repository runs it with the same command it uses for markdownlint. Prettier and markdownlint are already in place here and in nextnotes; nextnotes gains the custom rules in this story.

#### Acceptance Criteria

- [ ] `delta-implementation` treats the living-doc update, and ticking the criteria the PR meets, as part of done
- [ ] `delta-review` reports undocumented behavior changes as findings
- [ ] The lint runs in nextnotes' CI

### User story: Archive

**Blocked by:** Implementation and review.

**As a** developer running the lifecycle by hand\
**I want to** close a change\
**So that** the living layer, decisions and changelog are brought up to date

Adds `delta-archive` and the script that applies spec changes.

#### Acceptance Criteria

- [ ] Applying spec changes is idempotent: entries already in the spec are left alone
- [ ] A `CHANGELOG.md` entry is written from the spec changes
- [ ] The folder moves to `docs/archive/YYYYMMDD-<id>/`, and its tracker items point there

### User story: Discovery and audit

**Blocked by:** none.

**As a** developer running the lifecycle by hand\
**I want to** shape an idea before it is a change, and check the docs against the code from time to time\
**So that** the lifecycle has a front door and a periodic check

Migrates `architectural-interview` to `delta-discovery` and the drift part of `improve-architecture` to `delta-audit`.

#### Acceptance Criteria

- [ ] `delta-discovery` works outside a change and creates a change folder only when asked
- [ ] `delta-audit` reports requirements and architecture statements the code contradicts
