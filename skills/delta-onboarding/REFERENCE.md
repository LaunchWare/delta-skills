# delta-onboarding reference

## Classifying a section

Ask these from the top down. The first "yes" decides, with one exception: a settled choice that is also behavior a user relies on ("a missed plan is never shown as late") becomes both a decision record and a requirement.

| Question | Destination |
| --- | --- |
| Was it built and later retired, or superseded by a later document? | Archive only. A superseded decision becomes a rejected alternative in the record that replaced it |
| Is it a choice between alternatives that is settled, with or without the alternatives written down? ("We use X", "X, not Y", stack choices, "chosen over") | Decision record, `accepted`. One record per decision as it stands today, not per section or per numbered decision in the source |
| Is it a constraint on shape or scope that the team commits to, but that is not a behavior? ("the UI may not import the database layer", "no plugin registry") | Decision record if it rules something out; an invariant in the architecture overview if the code or a lint enforces it today |
| Is it a coding convention already stated in `AGENTS.md`? | Nothing: it is already where agents read it |
| Is it something deliberately not done, now or in this version? | Non-goals in `docs/product/overview.md`. Boundaries kept for a later version belong here too |
| Does it describe behavior a user or another system can rely on, **and does the code on the default branch do it today**? | Capability spec requirement |
| Does it describe behavior that is planned but not built (or only partly built)? | ADDED requirement in the open change's `spec-changes.md` |
| Does it describe structure, components, the domain model, contracts or invariants that exist in the code today? | `docs/architecture/`, rewritten from the code |
| Does it describe planned structure, a target architecture, a lifecycle or data layout not built yet? | The open change's `design.md`, under its "Target Design" section |
| Is it a plan: slices, phases, stories, milestones, build order, acceptance criteria? | Done: archive only. Not done: the open change's `design.md` stories (user stories, bugs and chores), with milestones and hypotheses in its `prd.md` |
| Is it a risk? | About planned work: the open change. About something built: Consequences of the decision that carries it, or Known limitations if a user meets it |
| Is it a way the product falls short today that no change plans to fix? | Known limitations in `docs/product/overview.md` |
| Is it an open question? | Planned: the open change. Otherwise archive only, and list it in the proposal |
| Is it a test plan? | Archive only. Scenarios come from it, and a rule a test enforces is an architecture invariant |
| Is it vocabulary? | The glossary in `docs/product/overview.md` |
| Is it prior art, research, measurements, or the history of how a decision was reached? | The Context section of the decision it informs |
| Is it vision, audience or motivation? | Vision and Users in `docs/product/overview.md`, or the open change's PRD goals if it is specific to that change |
| None of the above (superseded drafts, correspondence, stale notes, work in another repository) | Archive only. Say so explicitly in the proposal |

A section often splits: a paragraph of rationale goes to a decision while the rule it justifies goes to a spec. Classify by paragraph when a section mixes kinds.

### Telling current from planned

- A type, interface or port declared in the code is current state even if nothing implements it yet. Describe it in the architecture overview as declared, not as working.
- A package that exists only as a generated stub is current structure. Its planned responsibilities are not.
- An open PR is not the default branch. Treat its content as planned.
- When the code and the document disagree, the code wins for the living layer. Note the disagreement in the proposal.

### Choosing capabilities

A capability is something the system does that a user or another system relies on (the standard's Capability specs section), not a section of the old document and not a package. Group requirements by what the user relies on: "asking a question of a repository", "screening findings", not "the worker". Name a spec after a package only where that is natural.

### Choosing the open change's id

Use the name the source document already uses for the planned work (a version such as `v1`, or a project name). Ask in the proposal if there is none.

## The proposal

Write it as one markdown file, in this shape:

```markdown
# Onboarding proposal: <repository>

## Sources

| Document | Size | Last commit | Archive path |
| -------- | ---- | ----------- | ------------ |

## What the code shows today

<A short, factual list: packages, what each contains, what is enforced, what runs.>

## Mapping

### <document>

| Source section | Destination | Notes |
| --- | --- | --- |
| Scope (intro) | changes/v1/prd.md: Goals |  |
| Decisions settled: Execution | decisions/YYYYMMDD-<title> (accepted) | alternatives: ... |

## New files

- `docs/product/overview.md`: <one line>
- `docs/decisions/YYYYMMDD-<title>.md`: <decision in one line>
- ...

## Edits to existing files

- `AGENTS.md`: documentation section appended after the <tool> block
- `<file>:<line>`: "<citation>" → "<new target>"

## In flight

<Open PRs and branches that edit an archived document, and what each must edit instead.>

## Where the documents and the code disagree

<Each disagreement, and that the living layer will follow the code.>

## Findings

<Code that looks wrong: possible bugs for the user to triage. None become requirements.>

## Decisions for you

<Questions the user must answer, each under a short bold name rather than a number, with a recommendation: ambiguous classifications, the change id, whether to replace the README.>
```

Every section of every source document appears in its Mapping table, named by its heading text, including the ones that go only to the archive. Subheadings that repeat under each section of a document (a layer name, "Tests") are folded into their section's row.
