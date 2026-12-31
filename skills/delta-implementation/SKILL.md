---
name: delta-implementation
description: Step 4 of the Delta change lifecycle, after delta-design and before delta-agent-review. Builds one story from docs/changes/<id>/design.md as one PR of ordered commits, each a single behavior with its tests, code and doc lines, planned and approved before any code is written and kept within the story size budget. Also builds a small behavior change with no story as a direct change, one PR with no change folder, when it passes the standard's checklist. Use when the user wants to implement, build or work on a story, bug or chore, make a small change or fix, or pick up the next story of a change, in a repository that follows the Delta Documentation Standard.
---

# delta-implementation

Builds one story as one PR a reviewer can read in order: ordered commits, each one behavior with its tests, its code and the doc lines that describe it, and a short description that says how to read them.

**Write scope.** Code, tests, and the living docs the story makes untrue; for a direct change, also `CHANGELOG.md` and a new decision record when the change needs one. Inside the change folder, it ticks the story's acceptance criteria in `design.md` and edits `spec-changes.md` and the design's Target Design only where the build departed from them. It splits a story in `design.md` only with the user's agreement.

## Prerequisites

### Optional

- **`gh`, authenticated**: check with `gh auth status`. Used to open the PR and read CI. If absent, push the branch, print the description, and leave the PR to the user. Mention this once.
- **The repository's end-to-end tool**, whichever it is. Used to capture what a PR changes on screen. If absent, run the app and capture it another way, or say in the PR that nothing was captured.
- **Plannotator**: check with `command -v plannotator`. Used to review the plan. If absent, print the plan inline and ask for changes in chat. Mention this once.

## Templates

Read templates from the delta-skills repository's `templates/` if it is the working directory or the user names its location. Otherwise use the copies in this skill's `templates/` directory. Never invent a format a template already defines.

## Process

### Pick the story

Read the documentation section of `AGENTS.md`, then `docs/changes/<id>/design.md`: the user names the change and story, or it is the only open change, or ask. A request that names no story and belongs to no open change may be a direct change: check it first ([below](#check-a-direct-change)). A story whose blockers have not merged is not ready; say which blockers are open and offer the stories that are ready. Read the story, the `spec-changes.md` entries it ships, the capability specs and architecture they touch, the `accepted` decisions in the area, and the code.

#### Check a direct change

Check the request against the standard's direct-change checklist ([REFERENCE.md](REFERENCE.md#direct-changes)): one PR within the budget; at most one capability spec, none added or removed; no contract or migration; behavior the request already states; and no requirement an open change's `spec-changes.md` modifies, removes or renames. When in doubt, it fails.

- **It fails:** do not build. Say which item failed. For an open change's requirement, propose the work as a story in that change; otherwise hand off to `delta-requirements`.
- **It passes:** the request is the story. Read the capability spec it changes, the `accepted` decisions in the area and the code. The plan states the acceptance criteria, and names the decision record the change needs, if it makes a choice between alternatives or crosses a security or privacy boundary.

Two requests skip the checklist. A **probe**, temporary logging or a metric to diagnose a bug, is a PR with no behavior change: no spec edit and no changelog entry, and it links the bug's tracker item and leaves it open. A **revert** of a merged PR is a direct change whatever the checklist says ([REFERENCE.md](REFERENCE.md#direct-changes)).

When the request is a bug whose tracker item holds a diagnosis, read it, and plan its reproduction as the first failing test.

Work on a new branch from the default branch, named as `AGENTS.md` says branches are named (for an issue, usually by its tracker id), or after the story if it says nothing.

### Find the quality gates

Detect the formatters, linters, type checkers and test runners the repository uses ([REFERENCE.md](REFERENCE.md#quality-gates)). Prefer the repository's own scripts (`check`, `lint`, `test`) and its monorepo tool's targets over direct invocations. These are the checks every commit passes.

### Plan, and wait

Read every file you expect to change, and its neighbors, before planning. Ask the questions the code and docs cannot answer, then present the plan:

- **The commits, in order.** Prefactoring first, then the thinnest path that proves the story end to end, then each edge case or error path. For each: the behavior it adds, its tests, the doc lines it changes, and the acceptance criteria it meets. A commit is a vertical unit of work, never a layer or a phase: no commit that is only tests, only docs or only a schema.
- **The size:** an estimate of changed source lines, not counting tests, docs, lockfiles or generated files ([REFERENCE.md](REFERENCE.md#counting-changed-lines)).
- **Risks:** what could break, and what the plan leaves out.
- **The capture,** when the story has a visible outcome: the screen or flow the PR will show, and whether as screenshots or a video.

**Over the budget.** If the estimate is over 600 changed source lines, do not build. Propose splitting the story in `design.md` along behavior, the thinnest end-to-end story first, each part with its own acceptance criteria and estimate. Once the user agrees, write the split into `design.md` and its tracker items, and plan the first part.

- **Plannotator available:** write the plan to a file outside the repository and invoke the `plannotator-annotate` skill on it, then act on the annotations.
- **Otherwise:** print it inline and ask for changes.

Write no code before the user approves the plan. A Plannotator approval counts as that approval even when it arrives as a global comment (such as "approve"): proceed without asking again in chat.

### Build, one commit at a time

Follow the approved plan, commit by commit. Match the naming, error handling and structure of the neighboring code; change only what the plan describes; no speculative abstractions.

- **Test-first for logic:** services, controllers, utilities, data access, hooks and model classes. Red, green, refactor, one failing test at a time, the happy path before edge cases. A test that is hard to write is a sign to rethink the interface. Skip test-first for UI components, markup, styles and configuration.
- **Each commit carries its doc lines.** The living docs a commit makes untrue change in that commit, not in a docs commit at the end ([REFERENCE.md](REFERENCE.md#the-living-docs)): the `spec-changes.md` entries its behavior ships, applied to the capability specs; `docs/architecture/` if it changes the structure; a glossary term the story introduces; and a tick on each acceptance criterion in `design.md` it meets.
- **Each commit passes the gates** before the next begins. Commit messages follow the repository's convention, read from its log.

If the build forces a change to the plan, stop and say so before continuing. If what is built departs from `spec-changes.md` or from the Target Design in `design.md`, edit it in the same commit so it describes what was built, name the later stories that relied on the old version, and tell the user. If it would push the story over the budget, treat it as over the budget.

### Check the docs are done

The story is not done until the docs are. Before opening the PR, check:

- Every `spec-changes.md` entry the story ships is in the specs: ADDED and MODIFIED text present, REMOVED requirements absent, RENAMED headings renamed.
- Every acceptance criterion the PR meets is ticked, and no other.
- Nothing else in the living layer describes behavior the PR changed. Search the specs and the architecture overview for the names the PR touches.

For a direct change, check instead that the capability spec says what the PR does, `CHANGELOG.md` has its entry under `## [Unreleased]`, and the decision record the plan named is written.

A PR that changes no behavior says "No behavior change" in its description instead.

### Capture the visible outcome

When the PR changes what a user sees, show it in the description. Skip this for a PR with no visible outcome. Once the gates pass, and before opening the PR ([REFERENCE.md](REFERENCE.md#capturing-the-visible-outcome)):

- **Capture the real build,** never a mockup, with the repository's own end-to-end tool, in the state the story's test checks.
- **Screenshots by default,** one per outcome. Use a short video only when the outcome is motion or takes several steps.
- **Before and after** when the PR changes something that was already on screen; only after when it is new.
- **Fixture data only.** Look at every capture before it is uploaded: it shows what its caption says, and no real user data or secrets.

### Open the PR

Run every gate on the whole branch. Push it and open the PR with a description from `templates/pull-request.md`: what and why, the reading guide (one line per commit, saying what the reviewer learns from it), the proof, and the review focus. Attach the captures inline in the Proof section, each with a caption or alt text saying what to notice. Keep it short; it is read before the diff, and the commits carry the detail. A direct change uses the template's direct-change opening and lists its acceptance criteria in What and why; it links and closes a tracker item if one exists, and creates none.

When CI finishes, read its result. If it published recordings or traces that add to the proof, link them in the Proof section. A CI failure is fixed with a new commit.

### Address review findings

When the user brings findings on an open PR, from an agent review or a person's, take each one they chose to act on:

- **Fix:** a new commit on the branch, with its tests and doc lines like any other. Never rewrite or force-push commits a reviewer has read, so they reread only what changed. Add the new commit to the description's reading guide.
- **Accept as a risk:** one line in the description's Review focus, saying what the finding is and why it stays.
- **Dismiss:** nothing to record.

When the findings came from an agent review, add or keep the `Agent review:` line in Review focus, saying it ran and its findings are addressed. Run the gates again and push. If a fix changed what a capture shows, capture it again and replace it in the description.

### Finish

Report the PR, the criteria it ticked and any left open, any capture left out or not uploaded, and anything the build changed from the plan. The next stage in the lifecycle is `delta-agent-review`; name it, and do not run it.
