# delta-skills

A documentation standard (STANDARD.md), its templates (templates/), and the `delta-*` agent skills (skills/).

## Documentation

This repository follows the Delta Documentation Standard (version 0.7).

- **Read first:** `docs/product/overview.md` and `docs/architecture/overview.md`. Capability specs are in `docs/product/capabilities/`. These describe the system as it is now.
- **Decisions** are in `docs/decisions/`. `accepted` records are binding. `proposed` records are context, not rules. `superseded` records are history: follow the record that replaced them.
- **Changes** in progress are in `docs/changes/<id>/`. The archive (`docs/archive/`) is history and never describes the current system.
- **A PR updates the docs it makes untrue,** in the same PR: the capability specs, the architecture overview, and the change's `spec-changes.md` if the build departed from it. A PR with no behavior change says "No behavior change" in its description.
- **A small behavior change** may be a direct change, one PR with no change folder, when it passes the checklist in the standard's "Direct changes".

## Working in this repository

- **No attribution in commits or pull requests.** Don't add `Co-Authored-By` trailers, "Generated with" lines, session links, or any other agent or tool attribution to commit messages or PR descriptions.

- **Run `pnpm check` before committing.** It runs Prettier, markdownlint and the template sync check; CI runs the same. `pnpm format` fixes what can be fixed. Markdown is one paragraph per line: never hard-wrap prose.
- STANDARD.md is the source of every rule. When it changes a format, change the matching template in the same PR.
- Skills follow the ai-skills design principles: harness-agnostic, no harness-specific paths or invocation syntax, `name` and `description` frontmatter only, and dependencies in a `## Prerequisites` section.
