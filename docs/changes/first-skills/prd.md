# PRD: First Skills

| Change id | `first-skills` |
| :-- | :-- |
| Product lead | Dan Pickett |
| Tracker item | |
| Status | agreed |

## Goals and Context

The standard and templates exist. Nothing yet carries them out. This change builds the
`delta-*` skills, moves the predecessor skills over from [ai-skills](https://github.com/dpickett/ai-skills), and proves the
standard on a real existing codebase: delta-v, whose 74 KB design document is the clearest
case of documentation entropy available.

The rule for the order: do each step by hand before delta-v automates it.

## What This Change Is

- `delta-onboarding`, run on delta-v.
- The six change-lifecycle skills, migrated or new:
  - `delta-discovery` from `architectural-interview`
  - `delta-requirements` from `write-prd` (installed as `write-a-prd`)
  - `delta-design` from `prd-to-sdd` (installed as `prd-to-plan`)
  - `delta-implementation` from `do-work`
  - `delta-review` from `pr-review`
  - `delta-archive`, new
- `delta-audit`, from the drift-finding part of `improve-architecture`.
- The Tier 1 lint script, and a CI step for it in delta-v.
- A GitHub tracker adapter and the print-the-links fallback.

## What This Change Isn't

- Wiring delta-v's verbs to the skills. That lands with delta-v's own slices.
- A Shortcut adapter. It arrives when Synchrony is onboarded.
- Onboarding client repositories.

## Who It Serves and Why

### Dan, running the lifecycle by hand

Gets one named, ordered family of skills instead of verb phrases from different eras, and a
place where every document goes.

### delta-v

Gets default procedures for its `plan`, `review` and later `archive` verbs.

## Hypotheses and Measures

### Hypothesis 1

| We believe that: | separating living docs from changes keeps delta-v's docs true as it is built |
| :-- | :-- |
| To verify that, we will: | onboard delta-v and run its next changes through the lifecycle |
| And measure: | drift findings from `delta-audit` after each change archives |
| We are right if: | the audit after delta-v's slice 1 finds no more than a handful of drifted requirements, each one small |

## What It Needs to Do

See [spec-changes.md](spec-changes.md) for the requirements. Features:

- **Onboarding** an existing repository (needed for launch)
- **The change lifecycle skills** (needed for launch)
- **The Tier 1 lint** (needed for launch)
- **Audit** (after launch)

## Milestones

### Milestone 1: delta-v onboarded

_delta-v's docs folder follows the standard, its old design document is archived, and its
v1 slices are an open change._

### Milestone 2: the lifecycle runs end to end

_One real delta-v change goes from `delta-requirements` through `delta-archive`, and the
Tier 1 lint runs in its CI._
