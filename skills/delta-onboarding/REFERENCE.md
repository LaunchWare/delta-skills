# delta-onboarding reference

## Classifying a section

Ask these in order. The first "yes" decides.

| # | Question | Destination |
|---|---|---|
| 1 | Is it a choice between alternatives that is settled, with or without the alternatives written down? ("We use X", "X, not Y", stack choices, "chosen over") | Decision record, `accepted`. One record per decision, not per section |
| 2 | Is it a constraint on shape or scope that the team commits to, but that is not a behavior? ("the UI may not import the database layer", "no plugin registry") | Decision record if it rules something out; an invariant in the architecture overview if the code or a lint enforces it today |
| 3 | Is it something deliberately not done, now or in this version? | Non-goals in `docs/product/overview.md`. Boundaries kept for a later version belong here too |
| 4 | Does it describe behavior a user or another system can rely on, **and does the code on the default branch do it today**? | Capability spec requirement |
| 5 | Does it describe behavior that is planned but not built (or only partly built)? | ADDED requirement in the open change's `spec-changes.md` |
| 6 | Does it describe structure, components, the domain model, contracts or invariants that exist in the code today? | `docs/architecture/overview.md` |
| 7 | Does it describe planned structure, a target architecture, a lifecycle or data layout not built yet? | The open change's `design.md`, under a "Target design" section |
| 8 | Is it a plan: slices, phases, milestones, build order, acceptance criteria? | The open change's `design.md` slices; milestones and hypotheses go in its `prd.md` |
| 9 | Is it a risk, open question or measurement plan? | The open change's `prd.md` (hypotheses and measures) or `design.md` |
| 10 | Is it vocabulary? | The glossary in `docs/product/overview.md` |
| 11 | Is it prior art, research, or the history of how a decision was reached? | The Context section of the decision it informs |
| 12 | Is it vision, audience or motivation? | Vision and Users in `docs/product/overview.md`, or the open change's PRD goals if it is specific to that change |
| 13 | None of the above (superseded drafts, correspondence, stale notes) | Archive only. Say so explicitly in the proposal |

A section often splits: a paragraph of rationale goes to a decision while the rule it
justifies goes to a spec. Classify by paragraph when a section mixes kinds.

### Telling current from planned

- A type, interface or port declared in the code is current state even if nothing implements
  it yet. Describe it in the architecture overview as declared, not as working.
- A package that exists only as a generated stub is current structure. Its planned
  responsibilities are not.
- An open PR is not the default branch. Treat its content as planned.
- When the code and the document disagree, the code wins for the living layer. Note the
  disagreement in the proposal.

### Choosing capabilities

A capability is something the system does that a user or another system relies on (STANDARD
§4.2), not a section of the old document and not a package. Group requirements by what the
user relies on: "asking a question of a repository", "screening findings", not "the worker".
Name a spec after a package only where that is natural.

### Choosing the open change's id

Use the name the source document already uses for the planned work (a version such as `v1`,
or a project name). Ask in the proposal if there is none.

## The proposal

Write it as one markdown file, in this shape:

```markdown
# Onboarding proposal: <repository>

## Sources

| Document | Size | Last commit | Archive path |
|---|---|---|---|

## What the code shows today

<A short, factual list: packages, what each contains, what is enforced, what runs.>

## Mapping

| Source section | Destination | Notes |
|---|---|---|
| §1 Scope (intro) | changes/v1/prd.md: Goals | |
| §2 "Execution" | decisions/YYYYMMDD-<title> (accepted) | alternatives: ... |

## New files

- `docs/product/overview.md`: <one line>
- `docs/decisions/YYYYMMDD-<title>.md`: <decision in one line>
- ...

## Edits to existing files

- `AGENTS.md`: documentation section appended after the <tool> block
- `<file>:<line>`: "<citation>" → "<new target>"

## In flight

<Open PRs and branches that edit an archived document, and what each must edit instead.>

## Decisions for you

<Numbered questions the user must answer: ambiguous classifications, the change id,
whether to replace the README.>
```

Every section heading of every source document appears in the Mapping table exactly once,
including the ones that go only to the archive.
