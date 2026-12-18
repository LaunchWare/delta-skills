# PRD: First Skills

| Change id    | `first-skills` |
| :----------- | :------------- |
| Product lead | Dan Pickett    |
| Tracker item |                |
| Status       | agreed         |

## Goals and Context

The standard and templates exist. Nothing yet carries them out. This change builds the `delta-*` skills, moves the predecessor skills over from [ai-skills](https://github.com/dpickett/ai-skills), and proves the standard on a real existing codebase: nextnotes, whose PRD and eight design documents, each written for one change, are a rich case of documentation entropy.

The rule for the order: do each step by hand before delta-v automates it.

## What This Change Is

- `delta-onboarding`, run on nextnotes.
- The seven change-lifecycle skills, migrated or new:
  - `delta-discovery` from `architectural-interview`
  - `delta-requirements` from `write-prd` (installed as `write-a-prd`)
  - `delta-design` from `prd-to-sdd` (installed as `prd-to-plan`)
  - `delta-implementation` from `do-work`
  - `delta-agent-review` from `pr-review`
  - `delta-human-review`, new
  - `delta-archive`, new
- `delta-audit`, from the drift-finding part of `improve-architecture`.
- A GitHub tracker adapter and the print-the-links fallback.

## What This Change Isn't

- The Tier 1 lint, and a script that applies spec changes. Deterministic tooling lives in its own repository ([decision](../../decisions/20261218-deterministic-tooling-outside-the-skills-repository.md)), and is a later change.
- Wiring delta-v's verbs to the skills. That lands with delta-v's own stories.
- A Shortcut adapter. It arrives when Synchrony is onboarded.
- Onboarding client repositories.

## Who It Serves and Why

### Dan, running the lifecycle by hand

Gets one named, ordered family of skills instead of verb phrases from different eras, and a place where every document goes.

### delta-v

Gets default procedures for its `plan`, `review` and later `archive` verbs.

## Hypotheses and Measures

### Hypothesis 1

| We believe that: | separating living docs from changes keeps nextnotes' docs true as it is built |
| :-- | :-- |
| To verify that, we will: | onboard nextnotes and run its next changes through the lifecycle |
| And measure: | drift findings from `delta-audit` after each change archives |
| We are right if: | the audit after nextnotes' next change archives finds no more than a handful of drifted requirements, each one small |

## What It Needs to Do

See [spec-changes.md](spec-changes.md) for the requirements. Features:

- **Onboarding** an existing repository (needed for launch)
- **The change lifecycle skills** (needed for launch)
- **Audit** (after launch)

## Milestones

### Milestone 1: nextnotes onboarded

_nextnotes' docs folder follows the standard, its old PRD and design documents are archived, and any unbuilt work is an open change._

### Milestone 2: the lifecycle runs end to end

_One real nextnotes change goes from `delta-requirements` through `delta-archive`._
