# delta-skills

A documentation standard and the agent skills that carry it out, so a repository's product
and architecture docs stay true as the software changes.

- **[STANDARD.md](STANDARD.md)** is the standard. Start with §1, the lifecycle.
- **[templates/](templates/)** holds a template for each document the standard defines.
- **skills/** will hold the `delta-*` skills. They're being built in the open change
  [first-skills](docs/changes/first-skills/prd.md).

## The idea in one paragraph

PRDs and design docs are written to build something, then left to rot while agents keep
reading them as truth. delta-skills separates the **living layer** (product overview,
capability specs, architecture overview, decisions), which describes the system as it is now
and is the only thing that must stay true, from **changes** (PRD, design, spec changes),
which record intent and are archived when they ship. Every PR updates the living docs it
makes untrue, and a lint catches it when that doesn't happen.

## The lifecycle

| # | Skill | Replaces |
|---|---|---|
| 1 | `delta-discovery` | `architectural-interview` |
| 2 | `delta-requirements` | `write-a-prd` |
| 3 | `delta-design` | `prd-to-plan` |
| 4 | `delta-implementation` | `do-work` |
| 5 | `delta-review` | `pr-review` |
| 6 | `delta-archive` | (new) |
| | `delta-onboarding` | (new), once per repository |
| | `delta-audit` | the drift part of `improve-architecture` |

## Relationship to delta-v

delta-v's verbs run these skills by default: `plan` runs steps 2–3, `review` runs step 5,
and `archive` runs step 6. A repository can replace any verb's prompt. The standard doesn't
need delta-v.

## Design principles for the skills

The same as [ai-skills](../ai-skills/README.md): harness-agnostic, no harness-specific paths
or invocation syntax, `name` and `description` frontmatter only, and installable
dependencies declared in a `## Prerequisites` section.

This repository follows its own standard: see [docs/](docs/).
