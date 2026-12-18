---
name: delta-onboarding
description: Adopt the Delta Documentation Standard in an existing repository by building its living layer (product overview, capability specs, architecture overview, decision records) from the code and any existing PRDs or design documents, then archiving the originals unchanged. Runs once per repository, before the change lifecycle; afterwards hand off to delta-discovery or delta-requirements (or delta-implementation when onboarding leaves an open change with slices). Use when a repository has no docs/product, docs/architecture and docs/decisions yet, or when the user wants to onboard, adopt the standard, or split a large legacy design document into living docs.
---

# delta-onboarding

Builds the living layer for a repository that predates the standard (STANDARD.md §9). Nothing
is written until the user has approved the proposed split.

## Prerequisites

### Optional

- **Plannotator**: check with `command -v plannotator`. Used to review the proposed split.
  If absent, print the split inline and ask for changes in chat. Mention this once.
- **`gh`, authenticated**: check with `gh auth status`. Used to find open pull requests that
  touch the documents being archived, and tracker items to link from an open change. If
  absent, check local branches only, and say that open PRs and issues were not checked.

## Templates

Read templates from the delta-skills repository's `templates/` if it is the working
directory or the user names its location. Otherwise use the copies in this skill's
`templates/` directory. Never invent a format a template already defines.

## Process

Work on a new branch in the target repository. Before starting, confirm the working tree is
clean and the default branch is up to date.

### 1. Inventory

- **Documents:** README, `docs/`, any PRD, design, ADR or RFC files, `AGENTS.md` and any
  harness-specific agent files (note whether they are copies of `AGENTS.md`). For each source
  document record its path, size, last commit date (`git log -1 --format=%cs -- <path>`),
  and its section outline.
- **Code:** package manifests, workspace layout, entry points, CI, lint rules that encode
  architecture, and what each package actually contains, not what its README says.
- **In flight:** open PRs and unmerged branches that edit a source document, and open tracker
  items. A PR that edits a document you will archive will conflict with the move.
- **References:** every place that cites a source document, by path or by shorthand such as
  "SDD §3" (code comments, package descriptions, CI files, other docs).

### 2. Classify every section

Assign each section of each source document one destination, using the rules in
[REFERENCE.md](REFERENCE.md). The test that matters most: **is it true of the code on the
default branch today?** Present-tense prose in a design document is often a plan. Check each
claim against the code before calling it current state. Planned behavior goes to the open
change's `spec-changes.md` as ADDED requirements, not into capability specs.

### 3. Propose the split, and wait

Write the proposal to a file outside the repository (a temporary directory), using the
format in [REFERENCE.md](REFERENCE.md#the-proposal). It must cover every section of every
source document, so nothing is silently dropped. Then:

- **Plannotator available:** invoke the `plannotator-annotate` skill on the proposal file and
  act on the annotations that come back.
- **Otherwise:** print the proposal inline and ask for changes.

Revise and re-present until the user approves. Do not write any file in the repository
before approval. The questions in the proposal's "Decisions for you" section must all be
answered.

### 4. Write

In this order, so each step can link to the one before:

1. **Archive** each source document with `git mv`, unchanged, to
   `docs/changes/archive/<YYYY-MM-DD>-<slug>/<original filename>`, dated by its last commit.
   Commit the move on its own, so the history shows a rename and not a rewrite.
2. **Decisions:** `docs/decisions/YYYYMMDD-<title>.md` from `templates/decision.md`, status
   `accepted`, `Change` set to `none (recorded at onboarding from <archived path>)`. The
   file name carries today's date; the Date row carries when the decision was made, from
   `git log` of the passage that states it. Keep the rejected alternatives.
3. **Product overview**, then **capability specs** for behavior that exists today.
4. **Architecture overview:** current structure only.
5. **Open change**, if there is planned work: `docs/changes/<id>/prd.md`, `design.md` and
   `spec-changes.md`. Link existing tracker items from the slices.
6. **References:** repoint every citation found in step 1 to the new living doc or decision.
7. **Entry points:** add `templates/agents-section.md` to `AGENTS.md`, below any
   tool-managed block and without touching it. Apply the same to harness-specific copies of
   `AGENTS.md`. Replace a README that is generator boilerplate, if the user approved it.

Follow STANDARD.md §4: present tense, no history in living docs, specs within about three
pages, a one-sentence summary under each spec title.

### 5. Verify

- Every section in the proposal landed where the approved split said.
- The archived documents are byte-identical to their last committed version
  (`git diff -M --stat <base> -- docs/changes/archive/` shows only renames).
- Every relative link in the new docs resolves.
- No living doc describes something the code does not do.

### 6. Hand off

Open a pull request with the result, listing the archived documents, the conflicting
in-flight PRs and what each must now edit instead. Then name the next skill:
`delta-implementation` if onboarding opened a change with slices ready to build,
`delta-requirements` if a change needs a PRD, otherwise `delta-discovery`.
