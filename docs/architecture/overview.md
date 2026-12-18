# Architecture

A repository of markdown: one standard, templates, and agent skills that follow it.

Current state only. Rationale lives in [decisions](../decisions/); planned work lives in
[changes](../changes/).

## Context

- **Agent harnesses** (Claude Code, pi, Cursor and others) load the skills. Skills are
  installed with the `skills` / openskills CLI, the same way as `~/work/ai-skills`.
- **delta-v** runs the skills from its verbs' default prompts.
- **Adopting repositories** follow `STANDARD.md` and copy from `templates/`.

## Components

| Path | Responsibility |
|---|---|
| `STANDARD.md` | The standard itself, versioned. The source of every rule the skills and templates follow |
| `templates/` | One template per document type |
| `skills/` | The `delta-*` skills (none yet; see the open change [first-skills](../changes/first-skills/prd.md)) |
| `scripts/` | Deterministic helpers shared by skills and delta-v (none yet) |
| `docs/` | This repository's own documentation, following the standard |

## Invariants

- Skills follow the ai-skills design principles: harness-agnostic, no harness-specific
  paths or invocation syntax, `name` and `description` frontmatter only, and dependencies
  declared in a `## Prerequisites` section.
- A template changes in the same PR as the part of `STANDARD.md` that defines its format.
- `STANDARD.md` carries a semantic version. A change to a required format is a major
  version once the standard reaches 1.0.
