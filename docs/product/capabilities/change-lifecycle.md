# Change Lifecycle

The `delta-*` skills that take a change from a shaped problem or a diagnosed bug to an archived record, each doing one stage and handing off to the next.

## Requirements

### Requirement: Changes Live in Their Folder

The change-lifecycle skills SHALL write a change's PRD, design and spec changes only to `docs/changes/<id>/`, and new decisions only to `docs/decisions/` with status `proposed`. Two exceptions: opening a change that plans to fix a known limitation SHALL remove that limitation from the product overview, since a known limitation is one no change plans; and a direct change, which has no archive step to settle its decision, SHALL write it as `accepted`, agreed in its plan.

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

### Requirement: Designs Are Detailed Enough to Review

`delta-design` SHALL write a target design covering each topic the change touches (components and flow, data model, interfaces, failure and concurrency, scale and limits, rollout, risks and dependencies) and, for every change, security and privacy. It SHALL get the user's approval of the design before it presents the story breakdown.

#### Scenario: A change that adds tables

- **Given** a change that stores files members can open
- **When** `delta-design` presents its design
- **Then** it shows an entity relationship diagram, each new column, what deleting each parent does, and who may open a file and what enforces it

#### Scenario: A change that opens nothing new

- **Given** a change that only rewords messages
- **When** `delta-design` presents its design
- **Then** Security and Privacy says in one sentence that no access, input or data is new

### Requirement: Story PRs Update the Living Docs

`delta-implementation` SHALL treat updating the living docs a story makes untrue as part of done, in the same PR as the code, and SHALL tick the story's acceptance criteria that the PR meets. When the build departs from the target design, it SHALL correct the target design in the same PR.

#### Scenario: A story changes behavior

- **Given** a story that ships behavior described in `spec-changes.md`
- **When** its PR is opened
- **Then** the PR applies those entries to the capability specs

#### Scenario: A story builds a different table

- **Given** a target design in which a resource has one category
- **When** a story builds resources with several
- **Then** its PR changes the target design to match, and names the later stories that relied on it

#### Scenario: A story meets its criteria

- **Given** a story whose PR meets two of its three acceptance criteria
- **When** the PR is opened
- **Then** those two are ticked in `design.md` and the third is left open

### Requirement: Stories Sized for Review

`delta-design` SHALL size each story to at most about three days of work and about 500 changed lines of source, never more than 600, not counting tests, docs, lockfiles or generated files, and SHALL split a larger story along behavior, never by layer.

#### Scenario: A story over the budget

- **Given** a story estimated at 900 changed source lines
- **When** `delta-design` presents the breakdown
- **Then** the story is split into a thinnest end-to-end story and a later story for its edge cases, each with its estimate

### Requirement: Story PRs Read in Order

`delta-implementation` SHALL propose, in its plan and before writing code, the PR's commits in order, each one behavior with its tests, code and doc lines, and SHALL write the PR description from `templates/pull-request.md`. A plan over 600 changed source lines SHALL send the story back to `design.md` to be split.

#### Scenario: Planning a story

- **Given** a story ready to build
- **When** `delta-implementation` presents its plan
- **Then** the plan lists the commits in order, prefactoring first and the thinnest end-to-end path next, each with the acceptance criteria it meets

#### Scenario: A story that outgrows the budget

- **Given** a plan whose estimate exceeds 600 changed source lines
- **When** `delta-implementation` presents it
- **Then** it proposes a split of the story in `design.md` instead of building it

### Requirement: Agent Review From a Clean Context

`delta-agent-review` SHALL review a PR from a context that did not build it, using only the PR, its story (or, for a direct change, the acceptance criteria in its description), the living docs and the code, and SHALL report correctness, security, coherence and documentation findings privately to the author, posting nothing to the PR.

#### Scenario: A behavior change the docs miss

- **Given** a PR that changes behavior a capability spec describes, without updating the spec
- **When** `delta-agent-review` runs
- **Then** it reports the requirement the PR made untrue, as an advisory finding for the author to screen

#### Scenario: A commit that mixes concerns

- **Given** a PR whose commit holds two unrelated behaviors
- **When** `delta-agent-review` runs
- **Then** it reports the commit as a coherence finding

### Requirement: Guided Human Review

`delta-human-review` SHALL prepare a person's review of a PR whose agent findings are addressed. Above about 300 changed source lines or five commits it SHALL generate a reading guide that maps the commits to the story's acceptance criteria, names where to look closely and lists the accepted risks; below that it SHALL point to the description's reading guide.

#### Scenario: A large PR

- **Given** a PR of 450 changed source lines in six commits
- **When** `delta-human-review` runs
- **Then** it generates a reading guide that maps each commit to the acceptance criteria it meets

#### Scenario: No agent review ran

- **Given** a PR that no agent review has covered
- **When** `delta-human-review` runs
- **Then** the guide says so at the top, and the review goes ahead

### Requirement: Direct Changes

A behavior change SHALL skip the change folder, as a direct change, only when every item holds: it ships as one PR within the story size budget; it changes at most one capability spec and adds or removes no capability; it touches no contract or migration; the behavior needs no agreement before it is built; and it edits no requirement that an open change's `spec-changes.md` modifies, removes or renames. When in doubt, it SHALL open a change. A direct PR SHALL edit the capability spec, add a `CHANGELOG.md` entry, state its acceptance criteria in its description, and add a decision record when it makes a choice or crosses a security or privacy boundary. A revert of a merged PR SHALL ship as a direct change without these items, reverting the PR's doc lines with its code and unticking its story's acceptance criteria. `delta-implementation` SHALL check a request that names no story against these items before planning it, and `delta-agent-review` SHALL report a direct PR that fails them.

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

#### Scenario: Reverting a story that broke production

- **Given** a merged story PR of an open change that users are being hurt by
- **When** the user asks `delta-implementation` to revert it
- **Then** it builds the revert as a direct change without the checklist: the code and its doc lines reverted, the story's criteria unticked in `design.md`, and a changelog entry

### Requirement: PRs Show Their Visible Outcome

When a PR changes what a user sees, `delta-implementation` SHALL capture the built behavior with the repository's own end-to-end tool, whichever it is, and attach the capture inline in the PR description: screenshots, before and after when an existing screen changes, or a short video for motion or a flow of several steps. It SHALL capture fixture data only, and SHALL NOT commit captures or upload them to a third-party host. When it cannot capture or attach one, it SHALL say so. When a later fix changes what a capture shows, it SHALL replace the capture.

#### Scenario: A fix to an existing screen

- **Given** a story that changes the layout of an existing screen
- **When** `delta-implementation` opens its PR
- **Then** the Proof section shows a before and an after screenshot, taken with the same data and window size

#### Scenario: No way to upload

- **Given** a capture and a code host with no way to upload it from the command line
- **When** `delta-implementation` opens the PR
- **Then** it gives the user the files and where they go, and says the PR lacks them

#### Scenario: Nothing to see

- **Given** a story with no visible outcome
- **When** `delta-implementation` opens its PR
- **Then** the description has no capture

### Requirement: Bugs Are Diagnosed Before They Are Fixed

`delta-defect-triage` SHALL investigate a reported bug with the evidence sources available to it, requiring no particular product, and SHALL state its cause as confirmed, probable or unknown. It SHALL call a cause confirmed only when the bug reproduces on demand and every link from trigger to symptom has evidence. It SHALL change nothing on a live system, SHALL NOT read a production database unless `AGENTS.md` explicitly allows it, and SHALL NOT put a suspected security vulnerability in a tracker. When users are being hurt, it SHALL recommend a code mitigation, or say that none is safer than the bug, before looking for the cause, and build none. It SHALL compare the behavior with the capability spec to choose the next skill, and SHALL wait for the user's agreement before writing the tracker item and handing off. It SHALL search the tracker for the same bug, open or closed, at intake and again before filing, SHALL ask the user when an existing item might match, and SHALL NOT file a second item for the same bug.

#### Scenario: Code that breaks a requirement

- **Given** a bug that reproduces on demand and breaks a requirement no open change edits
- **When** the user agrees to the diagnosis
- **Then** the tracker item holds the reproduction and the confirmed cause, and the skill names `delta-implementation` as the next step

#### Scenario: A bug that will not reproduce

- **Given** a bug seen only in telemetry
- **When** attempts to reproduce it fail
- **Then** its cause is stated as probable or unknown, with the missing evidence and the probes that would supply it, and no permanent fix is presented as certain

#### Scenario: Users are being hurt now

- **Given** errors that began with a recent merge and are growing
- **When** the skill has judged the impact
- **Then** it recommends a mitigation, such as reverting the merge, with its cost and how to undo it, and waits for the user

#### Scenario: Behavior the spec asks for

- **Given** a report of behavior that matches its requirement
- **When** the skill compares it with the spec
- **Then** it reports that the code does what the spec says, and names `delta-requirements` if the user wants it changed

#### Scenario: A bug that was fixed before

- **Given** a closed tracker item for the same bug
- **When** the user agrees it matches and agrees to the diagnosis
- **Then** the skill comments the diagnosis on that item and reopens it, and files no new item

### Requirement: Archive Brings the Living Layer Current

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
