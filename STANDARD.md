# The Delta Documentation Standard

Version 0.10.0 (draft, 2026-12-31)

A convention for keeping a repository's documentation true as the software changes. It is plain markdown in the repository, needs no tool to adopt, and works on existing codebases. The `delta-*` skills in this repository carry it out.

The words SHALL, SHALL NOT and SHOULD in this document are used as in RFC 2119.

The standard follows [semantic versioning](https://semver.org). A major version is a change that leaves a conforming repository out of conformance, such as a required file moving or a format changing. A minor version adds something a repository may adopt and need not. A patch changes wording and no rule. Before 1.0, a change that breaks conformance bumps the minor version. A repository names the version it follows as major.minor in the documentation section of its `AGENTS.md`.

---

## The lifecycle

Read this section first. Everything else in the standard serves it.

```mermaid
flowchart LR
  O[delta-onboarding<br/>once per repository] --> L[(Living docs)]
  subgraph Change["Change lifecycle: docs/changes/&lt;id&gt;/"]
    direction LR
    D1[1. delta-discovery] --> D2[2. delta-requirements] --> D3[3. delta-design]
    D3 --> D4[4. delta-implementation] --> D5[5. delta-agent-review]
    D5 -->|findings| D4
    D5 --> D6[6. delta-human-review]
    D6 -->|next story| D4
    D6 --> D7[7. delta-archive]
  end
  L --> D1
  D4 -->|updates in each PR| L
  D7 -->|merges spec-changes.md| L
  A[delta-audit<br/>periodically] --> L
  T[delta-defect-triage<br/>when something breaks] -->|agreed fix or probe| D4
  T -->|needs agreement| D2
  T -->|bug story in an open change| D3
  T -.->|cause outside the repository| X[its owner]
```

| # | Skill | When | Produces |
| --- | --- | --- | --- |
| 1 | `delta-discovery` | A problem or idea needs shaping | Shared understanding; notes for the PRD |
| 2 | `delta-requirements` | The problem is understood | `changes/<id>/prd.md`, a first `spec-changes.md` |
| 3 | `delta-design` | The PRD is agreed | `changes/<id>/design.md` with its stories, proposed ADRs, tracker items |
| 4 | `delta-implementation` | A story is ready to build | Code, plus the living-doc updates, in one PR per story |
| 5 | `delta-agent-review` | A PR is open | Agent findings from a clean context, including whether the docs kept up, screened by the author |
| 6 | `delta-human-review` | The agent findings are addressed | A reading guide for a person's review |
| 7 | `delta-archive` | The last story has merged | Specs merged, ADRs accepted, a changelog entry, the folder archived |

A bug enters the lifecycle through `delta-defect-triage`, when something is broken. It produces a diagnosis with a stated confidence, in a tracker item, and hands it to step 2, 3 or 4: a mitigation, a probe and a fix are all changes.

Outside any change:

| Skill | When | Produces |
| --- | --- | --- |
| `delta-onboarding` | Once, to adopt the standard | The living layer, built from the code and any existing docs |
| `delta-audit` | Periodically | Drift findings: places where the docs and the code disagree |

Refactors and probes that change no behavior skip the change lifecycle. A probe is temporary logging or a metric, added to diagnose a bug and removed once it reports; its PR links the bug's tracker item and leaves it open. A small behavior change may skip it too, as a [direct change](#direct-changes): `delta-implementation` builds it from the request, with no change folder.

## Two layers

Documentation entropy comes from treating point-in-time documents as if they were current. The standard separates the two kinds:

- **The living layer** describes the system as it is now. It is the only documentation that must be kept true. Agents read it first.
- **Changes** describe intent: a PRD, a design, and the edits the change makes to the specs. A change is allowed to go stale once it ships, because it is a dated record. It is archived, never edited again, and never read as a description of the current system.

## Layout

```text
docs/
  product/
    overview.md                 vision, users, non-goals, glossary
    capabilities/<name>.md      one per capability: requirements and scenarios
  architecture/
    overview.md                 current structure: components, domain model, contracts
  decisions/
    YYYYMMDD-<title>.md         architecture decision records
  changes/
    <id>/
      prd.md
      design.md
      spec-changes.md
  archive/
    YYYYMMDD-<id>/              closed changes and archived legacy documents
CHANGELOG.md                    Keep a Changelog; written by delta-archive and direct changes
AGENTS.md                       includes the documentation section (templates/agents-section.md)
```

These paths are the default. A repository that cannot use them names its own in the documentation section of `AGENTS.md`, and the skills read them from there.

## The living layer

### Product overview

`docs/product/overview.md`, one page: vision, users, non-goals, known limitations and a glossary of domain terms. The glossary picks one word per concept and SHOULD list the synonyms to avoid, so specs and code use the same language. Later-version boundaries belong in the non-goals. Known limitations are the ways the product falls short today that are not planned in any change: each says what happens and, where there is one, the workaround.

### Capability specs

`docs/product/capabilities/<name>.md`, one per capability. A capability is something the system does that a user or another system relies on, not a feature or a ticket. One feature usually touches several capabilities.

- The requirements sit under one `## Requirements` heading, so the spec's outline has no gaps. Each is a level-3 heading, `### Requirement: <Name>`. The name is unique within the file and is how `spec-changes.md` refers to it. An ADDED requirement is applied at the end of this section.
- The requirement's first paragraph states it with SHALL or SHALL NOT.
- Each requirement has at least one scenario, `#### Scenario: <Name>`, written as Given / When / Then bullets.
- A spec SHOULD stay within about three pages. Past that, split the capability.
- Naming a spec after the package or module that implements it is encouraged where it is natural, never required.
- The first line under the title is a one-sentence summary. The docs index that agents scan is built from these lines.

### Architecture overview

`docs/architecture/overview.md` describes what is: context, the major components and how they connect, the domain model, key contracts and invariants. It holds no rationale (that is in the decisions) and no plans (those are in changes). When it grows too long, split it into several files in `docs/architecture/` and keep `overview.md` as the entry point.

### Decisions

`docs/decisions/YYYYMMDD-<title>.md`, using `templates/decision.md`.

- **The file name** is the date the record is written, then a slug of its title. Dates, not sequence numbers, so that records written on different branches never collide. A record is referred to by its full file name stem, for example `20261218-polling-not-webhooks`. The Date row inside the record is when the decision was made, which can be earlier.
- **Records written during onboarding** date their file by when the decision was made (the Date row), not the day they are written, so the folder keeps the order the decisions were made in.
- **Status** is one of `proposed`, `accepted` or `superseded`.
  - `accepted` decisions are binding.
  - `proposed` decisions are context, not rules.
  - `superseded` decisions are history. They SHALL name the decision that replaced them.
- A decision records only the decision in force, with enough rationale to apply it. Clarifications that change the decision become a new record that supersedes it. Accepted records are not rewritten, except to change their status.
- The rejected alternatives belong in the record. Agents need to know what was ruled out.
- **The Change row** holds the change's plain id (`saved-searches`), not a path to its folder. The folder moves when the change is archived, and the id still finds it in either place.

### Writing rule

Living docs are always written in the present tense, describing the current state. They never carry a history of how they got there ("previously X, now Y"). History lives in git, the decisions and the change archive.

## Changes

### Identity

A change's id is a short slug, for example `saved-searches`. A tracker id, if there is one, is recorded inside `prd.md`, not in the folder name. When archived, the folder moves to `docs/archive/YYYYMMDD-<id>/`, dated on the day it closes. The archive sits beside `docs/changes/`, not inside it, so a change folder keeps its depth when it moves and its relative links still resolve.

### Contents

| File | Written by | Holds |
| --- | --- | --- |
| `prd.md` | `delta-requirements` | Why and what: goals, users, scope and non-scope, hypotheses, milestones |
| `design.md` | `delta-design` | How: durable decisions, the target design, and the stories that deliver it |
| `spec-changes.md` | `delta-requirements`, refined by `delta-design` | The exact edits this change makes to the capability specs |

New decisions start as `proposed` records in `docs/decisions/`, linked from `design.md`.

The **target design** describes the system as it will be, in enough detail to review before any code is written. It has a section for each of these topics the change touches: components and flow, data model, interfaces, failure and concurrency, scale and limits, rollout, and risks and dependencies. A change to stored data SHALL show the tables or formats it adds or changes, with an entity relationship diagram when it adds a table. Every design SHALL have a section on security and privacy: who may do what and where it is enforced, untrusted input, sensitive data and abuse, or one sentence saying the change opens nothing new.

`design.md` breaks the work into **stories**, the same kinds of item a tracker holds, in the order they are built:

- **User story:** behavior a user gains, written as "As a", "I want to" and "So that", each on its own line, with acceptance criteria.
- **Bug:** what happens, what should happen, and how to reproduce it, with acceptance criteria.
- **Chore:** work with no user-facing outcome of its own (tooling, upgrades, restructuring), with why it is needed and acceptance criteria.

Acceptance criteria state functional outcomes, not interface elements or implementation. Each story names the stories that block it, so stories with no blocker between them can be built in parallel. Each story ships as one PR and is demoable or verifiable on its own once merged.

A story is sized so its PR can be reviewed as one piece: at most about three days of work, and about 500 changed lines of source, never more than 600. Tests, docs, lockfiles and generated files do not count. A story too big for that is split along behavior, the thinnest end-to-end path first and its edge cases and errors after, never by layer. Stories that touch the same files block one another, so they merge in turn.

### spec-changes.md

Grouped by capability file, then by operation. Each entry carries the full new requirement text, so the merge is mechanical.

```markdown
## capabilities/<name>.md

### ADDED Requirement: <Name>

<full requirement and scenarios, as they will appear in the spec>

### MODIFIED Requirement: <Name>

<full replacement text, not a description of the difference>

### REMOVED Requirement: <Name>

Reason: <why>

### RENAMED Requirement: <Old name> → <New name>
```

A capability file that does not exist yet is created by its ADDED entries.

### Applying the changes

The living layer is updated **in the same PR as the code**, story by story:

- A story PR that ships behavior applies the matching entries of `spec-changes.md` to the capability specs, and updates `docs/architecture/` if the structure changed.
- A story PR ticks the acceptance criteria it meets in `design.md`, in the same PR. A criterion left unticked after it is met is a doc the PR made untrue.
- `spec-changes.md` is not edited to record progress. Whether an entry is applied is read from the spec itself: ADDED and MODIFIED text present, REMOVED requirements absent.
- If the build departs from the plan, update `spec-changes.md` and the target design in `design.md` in the same PR so they describe what was actually built. Later stories build from both.

### Story pull requests

A story PR is written to be read in order:

- **Ordered commits, each a vertical unit of work:** one behavior with its tests, its code and the doc lines that describe it. Prefactoring comes first, then the thinnest end-to-end path, then each edge case or error path. Each commit passes the checks.
- **Within the size budget.** A story that outgrows it during the build goes back to `design.md` to be split, rather than shipping as a larger PR.
- **A short description** from `templates/pull-request.md`: what and why, a reading guide commit by commit, the proof that it works, and where a reviewer's judgment matters most.
- **Fixes after review are new commits.** Reviewed commits are not rewritten, so a reviewer rereads only what changed. The PR is squash-merged.

Each PR is reviewed twice. First an agent, in a context that did not build it, reviews it for correctness, security, coherence and docs that no longer describe the behavior (Tier 2 below); the author screens each finding and fixes, dismisses or records it as an accepted risk in the description. Then a person reviews it, guided by the description and, for a large PR, a fuller reading guide.

### Archiving

When the last story merges, `delta-archive`, in one PR:

1. Rescopes the change if the user drops a story that did not ship: the story comes out of `design.md`, and what only it delivered comes out of `prd.md` and `spec-changes.md`. The deferred work goes to the product overview, as a later version or a known limitation, and the story's tracker item is closed as not planned. The archive records what shipped.
2. Applies any entries of `spec-changes.md` that are not yet in the specs, and reports them. An entry whose requirement a PR outside the change edited after the change opened is reported and left unapplied, for the author to reconcile.
3. Moves the change's `proposed` decisions to `accepted`, and any record one of them supersedes to `superseded`. A proposed decision the user drops is deleted: it never took effect, and git keeps it.
4. Writes `CHANGELOG.md` entries under `## [Unreleased]`, following [Keep a Changelog](https://keepachangelog.com/en/1.1.0/): one bullet per behavior a user or operator notices, from `spec-changes.md` (an ADDED requirement under Added, MODIFIED and RENAMED under Changed, REMOVED under Removed) and from any story whose outcome a user or operator would notice.
5. Moves the folder to `docs/archive/YYYYMMDD-<id>/`.
6. Repoints the change's tracker items at the archived folder.

Archived changes are never edited.

### Direct changes

A behavior change MAY skip the change folder, as a **direct change**: one PR that edits the living docs itself. It qualifies only when every item holds:

1. It ships as one PR within the story size budget.
2. It changes at most one capability spec, and adds or removes no capability.
3. It touches no contract or migration.
4. The behavior needs no agreement before it is built: the request already states it.
5. It edits no requirement that an open change's `spec-changes.md` modifies, removes or renames. Such work becomes a story in that change. Adding a requirement, or editing one no open change touches, is fine.

When in doubt, open a change. A direct PR:

- Edits the capability spec, and the architecture overview if the structure changed.
- Adds its entry to `CHANGELOG.md` under `## [Unreleased]`, following [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
- States its acceptance criteria in its description, from `templates/pull-request.md`.
- Adds a decision record when it makes a choice between alternatives, or crosses a security or privacy boundary, saying what the trade-off is. With no archive step to settle it, the record is `accepted`, agreed when the plan is.
- Links and closes a tracker item if one exists, and creates none.

A revert of a merged PR ships as a direct change whatever the checklist says, since it returns the docs to a state a review already accepted. It reverts the PR's doc lines with its code, unticks the story's acceptance criteria in `design.md` if the PR was a story, and adds a changelog entry.

It is reviewed like any other PR, and the agent review reports a direct PR that fails the checklist.

## Trackers

The repository is the source of truth. A tracker (GitHub Issues, Shortcut, Linear) only gets tracking items: a short summary and a link to `docs/changes/<id>/`, with one item per story, of the matching type, as sub-items when the tracker supports them. When the change is archived, `delta-archive` repoints those links at `docs/archive/YYYYMMDD-<id>/`.

A tracker item MAY exist before its change folder, for work that still needs shaping: an open question, a gap someone noticed, a fix not yet specified. It holds a short statement of the problem and nothing the change will later decide. A bug's item MAY also hold its diagnosis: the impact, how to reproduce it, the cause with its confidence, and the evidence. When `delta-requirements` creates the change folder, it links the item to it, and from then on the item follows the rules above.

The tracker is inferred: a GitHub remote means GitHub Issues. Any other tracker is named in the documentation section of `AGENTS.md`. With no tracker, the skills print the summaries and links instead.

## Documentation as a lint

Docs are updated in each PR by intent. When intent fails, three tiers catch it:

| Tier | What | Runs | On failure |
| --- | --- | --- | --- |
| 1 | Structural checks: `spec-changes.md` entries refer to requirements that exist (or are ADDED); decision status is valid and superseded records name their replacement; internal links and referenced paths resolve | A script in CI, no model | Blocks the merge |
| 1 | A PR changes source files and nothing under `docs/` | Same script | Warning. A line "No behavior change" in the PR description clears it |
| 2 | Did behavior change in a way the docs no longer describe? The model reads the diff and the docs index, then the specs it judges relevant | `delta-agent-review` | Advisory finding, screened by the author before it is acted on |
| 3 | Specs and architecture compared against the whole codebase | `delta-audit`, periodically | Findings, triaged into changes or fixes |

A repository that is still adopting the standard runs Tier 1 as warnings only, and turns on blocking once the team has adopted it.

## Agent entry point

`AGENTS.md` includes the section in `templates/agents-section.md`. The standard names no harness-specific file. A harness that needs its own file points it at `AGENTS.md`. It stays short: where the docs are, the decision-status rules, and the rule that a PR updates the docs it makes untrue. It links to the docs rather than repeating them.

## Adopting the standard in an existing repository

`delta-onboarding` builds the living layer from the code and any existing documents:

- Current-state material in old PRDs and design docs goes to capability specs and the architecture overview.
- Settled decisions and their rejected alternatives become decision records, `accepted`.
- Work that is planned but not built becomes an open change folder.
- Design prose is often a plan written in the present tense. Each statement is checked against the code on the default branch: what the code does goes to the living layer, what it doesn't goes to the open change. Where a document and the code disagree, the code wins, and code that looks wrong is reported as a finding rather than written as a requirement.
- Onboard from a quiet default branch. Open pull requests that edit the old documents are merged or closed first; any left open are listed in the onboarding PR with what each must edit instead.
- Old documents are moved as-is to `docs/archive/YYYYMMDD-<name>/<original file name>`, dated by their last commit, so nothing is lost and nothing stale is left looking current.
