# Architecture

A repository of markdown: one standard, templates, and agent skills that follow it.

Current state only. Rationale lives in [decisions](../decisions/); planned work lives in [changes](../changes/).

## Context

- **Agent harnesses** (Claude Code, pi, Cursor and others) load the skills. Skills are installed with Vercel's `skills` CLI (`pnpm dlx skills add LaunchWare/delta-skills`), or by copying a skill's directory; nothing depends on the CLI ([decision](../decisions/20261218-installed-with-the-skills-cli-not-as-a-dependency.md)). Claude can also add the repository as a plugin marketplace, which installs every skill as one plugin from the same `skills/` layout.
- **delta-v**, LaunchWare's proprietary software factory, runs the skills from its verbs' default prompts. Nothing in this repository depends on it.
- **Adopting repositories** follow `STANDARD.md` and copy from `templates/`.

## Components

| Path | Responsibility |
| --- | --- |
| `STANDARD.md` | The standard itself, versioned. The source of every rule the skills and templates follow |
| `templates/` | One template per document type |
| `skills/` | The `delta-*` skills, one directory each, with a `SKILL.md`. Each bundles copies of the templates it uses in its own `templates/`. Built so far: `delta-onboarding`, `delta-requirements`, `delta-design`, `delta-implementation`, `delta-agent-review`, `delta-human-review` and `delta-defect-triage`; the rest arrive with the open change [first-skills](../changes/first-skills/prd.md) |
| `.claude-plugin/marketplace.json` | Makes the repository a Claude plugin marketplace with one plugin, `delta-skills`, whose source is the repository root. It sets no version, so installs follow commits |
| `scripts/` | Maintenance scripts for this repository. `sync-skill-templates.sh` refreshes each skill's bundled templates from `templates/`, and with `--check` fails when one is out of date |
| `docs/` | This repository's own documentation, following the standard |
| `package.json`, `.prettierrc.json`, `.markdownlint.jsonc`, `.markdownlint-cli2.jsonc` | Formatting and linting for every markdown file outside `docs/archive/`. `pnpm check` runs Prettier, markdownlint and the template sync check, and `.github/workflows/check.yml` runs it on every PR. `templates/.markdownlint.jsonc` allows placeholders and fragments in templates and is bundled with them |

## Invariants

- Skills follow the ai-skills design principles: harness-agnostic, no harness-specific paths or invocation syntax, `name` and `description` frontmatter only, and dependencies declared in a `## Prerequisites` section.
- A skill names the next skill in the lifecycle and never runs it, so each stage can run in its own process.
- A skill lives at `skills/<name>/SKILL.md` and works when its directory is installed alone, with no installer required.
- A template changes in the same PR as the part of `STANDARD.md` that defines its format.
- A skill's bundled templates are identical to `templates/` (`scripts/sync-skill-templates.sh --check`).
- `STANDARD.md`, `templates/` and `skills/` are open, under the [MIT license](../decisions/20261218-open-source-under-mit.md), and name no proprietary product.
- Every markdown file outside `docs/archive/` passes `pnpm check`: formatted by Prettier with one paragraph per line, and clean under markdownlint ([decision](../decisions/20261218-prettier-and-markdownlint-one-paragraph-per-line.md)).
- `STANDARD.md` carries a semantic version, by the rules in its introduction. A change to a format bumps the version in the same PR, and a repository's `AGENTS.md` names it.
