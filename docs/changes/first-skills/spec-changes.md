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

The change-lifecycle skills SHALL write a change's PRD, design and spec changes only to `docs/changes/<id>/`, and new decisions only to `docs/decisions/` with status `proposed`. The one exception: opening a change that plans to fix a known limitation SHALL remove that limitation from the product overview, since a known limitation is one no change plans.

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

### ADDED Requirement: Archive Brings the Living Layer Current

`delta-archive` SHALL apply any spec changes not yet in the specs, settle the change's proposed decisions, write a `CHANGELOG.md` entry, and move the folder to `docs/archive/YYYYMMDD-<id>/`, repointing its tracker items there. Applying spec changes SHALL be idempotent.

#### Scenario: Some entries were applied by story PRs

- **Given** a change whose stories applied some of its spec changes
- **When** `delta-archive` runs
- **Then** it applies only the remaining entries and reports which ones they were

## capabilities/documentation-lint.md

### ADDED Requirement: Structural Checks Block

The Tier 1 lint SHALL fail when a spec-change entry refers to a requirement that doesn't exist and isn't ADDED, when a decision's status is invalid or a superseded decision names no replacement, or when an internal link or referenced path doesn't resolve.

#### Scenario: A broken requirement reference

- **Given** a `MODIFIED Requirement: Publication` entry
- **When** the capability spec has no requirement named Publication
- **Then** the lint fails and names the entry

### ADDED Requirement: Unchanged Docs Warn

The Tier 1 lint SHALL warn when a PR changes source files and nothing under `docs/`, unless the PR description contains "No behavior change".

#### Scenario: A refactor

- **Given** a PR that only restructures code
- **When** its description says "No behavior change"
- **Then** the lint passes with no warning

### ADDED Requirement: Advisory Mode for Adopting Repositories

The Tier 1 lint SHALL support a mode in which every failure is reported as a warning.

#### Scenario: A client repository still adopting the standard

- **Given** the lint runs in advisory mode
- **When** it finds a broken link
- **Then** it reports the problem and exits successfully

## capabilities/audit.md

### ADDED Requirement: Report Drift Across the Repository

`delta-audit` SHALL compare the capability specs and architecture overview against the code and report each statement the code contradicts, with the evidence.

#### Scenario: A requirement the code no longer meets

- **Given** a requirement that a merged PR broke without updating the spec
- **When** `delta-audit` runs
- **Then** it reports the requirement, the code that contradicts it, and whether a change or a spec fix is the likely remedy
