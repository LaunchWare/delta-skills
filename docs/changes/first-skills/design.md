# Design: First Skills

> Change: `first-skills`. PRD: [prd.md](prd.md). Spec changes: [spec-changes.md](spec-changes.md).

## Durable Decisions

- **Skill layout:** `skills/delta-<stage>/SKILL.md`, with bundled references and scripts
  beside it. Directory name and skill name are the same.
- **Skill descriptions** state the skill's position in the lifecycle and which skill comes
  before and after it ([skills named by lifecycle stage](../../decisions/20261218-skills-named-by-lifecycle-stage.md)).
- **Templates** are read from this repository's `templates/` when available, and each skill
  bundles a copy as a fallback so it works when installed alone.
- **Deterministic steps** (the lint, applying spec changes) are scripts in `scripts/`, called
  by the skills and later by delta-v
  ([plain markdown, not the OpenSpec CLI](../../decisions/20261218-plain-markdown-not-the-openspec-cli.md)).
- **Installation** uses the same `skills` CLI setup as [ai-skills](https://github.com/dpickett/ai-skills). The migrated skills
  are removed from ai-skills once their delta-* replacements are installed.

## Slices

### Slice 1: Onboard nextnotes

**Objective:** As Dan, I can run `delta-onboarding` on nextnotes and get a living layer, so
a PRD and eight software design documents, written one change at a time, stop being the
only description of the system.

The skill reads the code and the existing documents, proposes the living layer for review,
then writes it. nextnotes has a longer history of shipped work than any other candidate, so
it tests what a single design document cannot: documents that overlap, later ones that
revise earlier ones, and a mix of shipped and planned work. Current behavior becomes
capability specs and the architecture overview, settled choices become accepted decisions,
unbuilt work becomes an open change, and the old documents are archived.

**Acceptance criteria**

- [ ] nextnotes has `docs/product`, `docs/architecture` and `docs/decisions`, and an open
      change for any planned work
- [ ] The old PRD and design documents are in `docs/archive/`, unchanged
- [ ] nextnotes' `AGENTS.md` has the documentation section
- [x] Dan reviewed the proposed split before it was written

The first three are met in nextnotes PR #139, open for review.

### Slice 2: Requirements and design

**Objective:** As Dan, I can shape a change into a PRD, spec changes and a sliced design
inside `docs/changes/<id>/`.

Migrates `write-prd` to `delta-requirements` and `prd-to-sdd` to `delta-design`, writing to
the change folder and creating tracking items through the GitHub adapter (or printing them).

**Acceptance criteria**

- [ ] Both skills write only inside `docs/changes/<id>/` and `docs/decisions/`
- [ ] `delta-design` creates `proposed` decision records for durable decisions
- [ ] Tracker items link back to the change folder

### Slice 3: Implementation and review

**Objective:** As Dan, slice PRs carry their doc updates, and review flags the ones that
don't.

Migrates `do-work` to `delta-implementation` and `pr-review` to `delta-review`, and adds the
Tier 1 lint script with a CI step in nextnotes.

**Acceptance criteria**

- [ ] `delta-implementation` treats the living-doc update as part of done
- [ ] `delta-review` reports undocumented behavior changes as findings
- [ ] The lint runs in nextnotes' CI

### Slice 4: Archive

**Objective:** As Dan, I can close a change and have the living layer, decisions and
changelog brought up to date.

Adds `delta-archive` and the script that applies spec changes.

**Acceptance criteria**

- [ ] Applying spec changes is idempotent: entries already in the spec are left alone
- [ ] A `CHANGELOG.md` entry is written from the spec changes
- [ ] The folder moves to `docs/archive/YYYYMMDD-<id>/`, and its tracker items point there

### Slice 5: Discovery and audit

**Objective:** As Dan, the lifecycle has a front door and a periodic check.

Migrates `architectural-interview` to `delta-discovery` and the drift part of
`improve-architecture` to `delta-audit`.

**Acceptance criteria**

- [ ] `delta-discovery` works outside a change and creates a change folder only when asked
- [ ] `delta-audit` reports requirements and architecture statements the code contradicts
