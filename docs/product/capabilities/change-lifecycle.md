# Change Lifecycle

The `delta-*` skills that take a change from a shaped problem to an archived record, each doing one stage and handing off to the next.

## Requirements

### Requirement: Changes Live in Their Folder

The change-lifecycle skills SHALL write a change's PRD, design and spec changes only to `docs/changes/<id>/`, and new decisions only to `docs/decisions/` with status `proposed`. The one exception: opening a change that plans to fix a known limitation SHALL remove that limitation from the product overview, since a known limitation is one no change plans.

#### Scenario: Writing a PRD

- **Given** a shaped problem
- **When** `delta-requirements` runs
- **Then** it writes `docs/changes/<id>/prd.md` and a first `spec-changes.md`, and puts no PRD content in the tracker

#### Scenario: Opening a change for a known limitation

- **Given** a product overview that lists a known limitation
- **When** `delta-requirements` opens a change that plans to fix it
- **Then** the limitation is removed from the overview in the same commit as the change folder, and the PRD names it

### Requirement: Skills State Their Place in the Lifecycle

Each `delta-*` skill's description SHALL state its position in the lifecycle, and the skill SHALL end by naming the next skill to run.

#### Scenario: Finishing a design

- **Given** `delta-design` has written `design.md`
- **When** it finishes
- **Then** it names `delta-implementation` as the next step

### Requirement: Stories Sized for Review

`delta-design` SHALL size each story to at most about three days of work and about 500 changed lines of source, never more than 600, not counting tests, docs, lockfiles or generated files, and SHALL split a larger story along behavior, never by layer.

#### Scenario: A story over the budget

- **Given** a story estimated at 900 changed source lines
- **When** `delta-design` presents the breakdown
- **Then** the story is split into a thinnest end-to-end story and a later story for its edge cases, each with its estimate
