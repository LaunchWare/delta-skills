# Spec Changes: first-skills

## capabilities/onboarding.md

### ADDED Requirement: Build the Living Layer from an Existing Repository

`delta-onboarding` SHALL build `docs/product`, `docs/architecture` and `docs/decisions` from the repository's code and existing documents, following the standard's section on adopting it in an existing repository.

#### Scenario: A large legacy design document

- **Given** a repository whose design lives in one long document
- **When** `delta-onboarding` runs
- **Then** current-state sections become capability specs and the architecture overview, settled decisions become `accepted` records, planned-but-unbuilt work becomes an open change, and the original document moves to `docs/archive/` unchanged

### ADDED Requirement: Review Before Writing

`delta-onboarding` SHALL present the proposed split for review before writing any file.

#### Scenario: Dan changes the split

- **Given** a proposed mapping of old sections to new documents
- **When** Dan moves a section to a different document
- **Then** the files are written with his mapping

## capabilities/change-lifecycle.md

### ADDED Requirement: Changes Live in Their Folder

The change-lifecycle skills SHALL write a change's PRD, design and spec changes only to `docs/changes/<id>/`, and new decisions only to `docs/decisions/` with status `proposed`. Two exceptions: opening a change that plans to fix a known limitation SHALL remove that limitation from the product overview, since a known limitation is one no change plans; and a direct change, which has no archive step to settle its decision, SHALL write it as `accepted`, agreed in its plan.

#### Scenario: Writing a PRD

- **Given** a shaped problem
- **When** `delta-requirements` runs
- **Then** it writes `docs/changes/<id>/prd.md` and a first `spec-changes.md`, and puts no PRD content in the tracker

#### Scenario: Opening a change for a known limitation

- **Given** a product overview that lists a known limitation
- **When** `delta-requirements` opens a change that plans to fix it
- **Then** the limitation is removed from the overview in the same commit as the change folder, and the PRD names it

### ADDED Requirement: Skills State Their Place in the Lifecycle

Each `delta-*` skill's description SHALL state its position in the lifecycle, and the skill SHALL end by naming the next skill to run.

#### Scenario: Finishing a design

- **Given** `delta-design` has written `design.md`
- **When** it finishes
- **Then** it names `delta-implementation` as the next step

### ADDED Requirement: Story PRs Update the Living Docs

`delta-implementation` SHALL treat updating the living docs a story makes untrue as part of done, in the same PR as the code, and SHALL tick the story's acceptance criteria that the PR meets.

#### Scenario: A story changes behavior

- **Given** a story that ships behavior described in `spec-changes.md`
- **When** its PR is opened
- **Then** the PR applies those entries to the capability specs

#### Scenario: A story meets its criteria

- **Given** a story whose PR meets two of its three acceptance criteria
- **When** the PR is opened
- **Then** those two are ticked in `design.md` and the third is left open

### ADDED Requirement: Stories Sized for Review

`delta-design` SHALL size each story to at most about three days of work and about 500 changed lines of source, never more than 600, not counting tests, docs, lockfiles or generated files, and SHALL split a larger story along behavior, never by layer.

#### Scenario: A story over the budget

- **Given** a story estimated at 900 changed source lines
- **When** `delta-design` presents the breakdown
- **Then** the story is split into a thinnest end-to-end story and a later story for its edge cases, each with its estimate

### ADDED Requirement: Story PRs Read in Order

`delta-implementation` SHALL propose, in its plan and before writing code, the PR's commits in order, each one behavior with its tests, code and doc lines, and SHALL write the PR description from `templates/pull-request.md`. A plan over 600 changed source lines SHALL send the story back to `design.md` to be split.

#### Scenario: Planning a story

- **Given** a story ready to build
- **When** `delta-implementation` presents its plan
- **Then** the plan lists the commits in order, prefactoring first and the thinnest end-to-end path next, each with the acceptance criteria it meets

#### Scenario: A story that outgrows the budget

- **Given** a plan whose estimate exceeds 600 changed source lines
- **When** `delta-implementation` presents it
- **Then** it proposes a split of the story in `design.md` instead of building it

### ADDED Requirement: Agent Review From a Clean Context

`delta-agent-review` SHALL review a PR from a context that did not build it, using only the PR, its story (or, for a direct change, the acceptance criteria in its description), the living docs and the code, and SHALL report correctness, security, coherence and documentation findings privately to the author, posting nothing to the PR.

#### Scenario: A behavior change the docs miss

- **Given** a PR that changes behavior a capability spec describes, without updating the spec
- **When** `delta-agent-review` runs
- **Then** it reports the requirement the PR made untrue, as an advisory finding for the author to screen

#### Scenario: A commit that mixes concerns

- **Given** a PR whose commit holds two unrelated behaviors
- **When** `delta-agent-review` runs
- **Then** it reports the commit as a coherence finding

### ADDED Requirement: Guided Human Review

`delta-human-review` SHALL prepare a person's review of a PR whose agent findings are addressed. Above about 300 changed source lines or five commits it SHALL generate a reading guide that maps the commits to the story's acceptance criteria, names where to look closely and lists the accepted risks; below that it SHALL point to the description's reading guide.

#### Scenario: A large PR

- **Given** a PR of 450 changed source lines in six commits
- **When** `delta-human-review` runs
- **Then** it generates a reading guide that maps each commit to the acceptance criteria it meets

#### Scenario: No agent review ran

- **Given** a PR that no agent review has covered
- **When** `delta-human-review` runs
- **Then** the guide says so at the top, and the review goes ahead

### ADDED Requirement: Direct Changes

A behavior change SHALL skip the change folder, as a direct change, only when every item holds: it ships as one PR within the story size budget; it changes at most one capability spec and adds or removes no capability; it touches no contract or migration; the behavior needs no agreement before it is built; and it edits no requirement that an open change's `spec-changes.md` modifies, removes or renames. When in doubt, it SHALL open a change. A direct PR SHALL edit the capability spec, add a `CHANGELOG.md` entry, state its acceptance criteria in its description, and add a decision record when it makes a choice or crosses a security or privacy boundary. `delta-implementation` SHALL check a request that names no story against these items before planning it, and `delta-agent-review` SHALL report a direct PR that fails them.

#### Scenario: A small change with a security trade-off

- **Given** a request to make a tool bind to the LAN by default, in a repository whose shell-environment spec describes its settings
- **When** `delta-implementation` runs with no story named
- **Then** it builds it as a direct change: one PR that edits the spec, adds a changelog entry, and adds a decision record weighing the exposure against the alternatives

#### Scenario: A requirement an open change also edits

- **Given** a request that would change a requirement an open change's `spec-changes.md` modifies
- **When** `delta-implementation` checks it
- **Then** it does not build it directly, and proposes it as a story in that open change

#### Scenario: A change that needs agreement first

- **Given** a request whose behavior is still open to debate
- **When** `delta-implementation` checks it
- **Then** it names the item that failed and hands off to `delta-requirements`

### ADDED Requirement: Archive Brings the Living Layer Current

`delta-archive` SHALL close a change in one PR: rescope away the stories the user drops, apply any spec changes not yet in the specs, accept the change's proposed decisions and delete the dropped ones, write `CHANGELOG.md` entries, and move the folder to `docs/archive/YYYYMMDD-<id>/`, repointing its tracker items there. Applying spec changes SHALL be idempotent. An entry whose requirement a PR outside the change edited after the change opened SHALL be reported and left unapplied.

#### Scenario: Some entries were applied by story PRs

- **Given** a change whose stories applied some of its spec changes
- **When** `delta-archive` runs
- **Then** it applies only the remaining entries and reports which ones they were

#### Scenario: A direct change edited the same requirement

- **Given** a MODIFIED entry for a requirement that a direct PR edited after the change opened
- **When** `delta-archive` runs
- **Then** it leaves the entry unapplied and reports the requirement and the PR, for the author to reconcile

#### Scenario: A story is dropped

- **Given** a change with a story that did not ship, which the user drops
- **When** `delta-archive` runs
- **Then** the story and what only it delivered come out of the change folder, the deferred work is recorded in the product overview, its tracker item is closed as not planned, and a proposed decision only it needed is deleted

## capabilities/templates.md

### MODIFIED Requirement: A Template for Each Document Type

The repository SHALL provide a template in `templates/` for each document the standard defines: `prd.md`, `design.md`, `spec-changes.md`, `capability.md`, `product-overview.md`, `architecture-overview.md`, `decision.md`, `pull-request.md` for a story PR's description, and `agents-section.md` for the documentation section of `AGENTS.md`.

#### Scenario: Starting a new capability spec

- **Given** a repository that follows the standard
- **When** someone writes a spec for a new capability
- **Then** they copy `templates/capability.md`, and its headings match the requirement and scenario format in STANDARD.md's Capability specs section

## capabilities/audit.md

### ADDED Requirement: Report Drift Across the Repository

`delta-audit` SHALL compare the capability specs and architecture overview against the code and report each statement the code contradicts, with the evidence.

#### Scenario: A requirement the code no longer meets

- **Given** a requirement that a merged PR broke without updating the spec
- **When** `delta-audit` runs
- **Then** it reports the requirement, the code that contradicts it, and whether a change or a spec fix is the likely remedy
