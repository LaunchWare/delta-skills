# delta-implementation reference

## Quality gates

Look for these, and record which are present. The repository's own scripts come first: they may wrap any of the tools below.

| Look for | What it means | Run |
| --- | --- | --- |
| `package.json` scripts | Wrapped checks | `<pm> run check`, `lint`, `test`, `typecheck`, `format` |
| `nx.json` | Nx monorepo | `<pm> exec nx affected -t lint test typecheck build`, or `nx run <project>:<target>` |
| `turbo.json` | Turborepo | `<pm> exec turbo run lint test typecheck` filtered to the affected packages |
| `Makefile` | Make targets | `make check`, or `lint`, `test`, `typecheck` |
| `eslint.config.*`, `.eslintrc*`; `biome.json` | Lint | `eslint --fix <files>`; `biome lint --write <files>` |
| `.prettierrc*`, `prettier.config.*` | Format | `prettier --write <files>` |
| `tsconfig.json` | Type check | `tsc --noEmit` |
| `ruff.toml`, `pyproject.toml` `[tool.ruff]`; `mypy.ini`, `pyrightconfig.json` | Python lint and types | `ruff format`, `ruff check --fix`; `mypy`, `pyright` |
| `.rubocop.yml`, `.standard.yml` | Ruby | `rubocop -a`, `standardrb --fix` |
| `Cargo.toml` | Rust | `cargo fmt`, `cargo clippy`, `cargo test` |
| `go.mod` | Go | `gofmt -w`, `golangci-lint run`, `go test ./...` |
| `.markdownlint*` | Markdown | `markdownlint-cli2` |

`<pm>` is the package manager the lockfile names: `pnpm-lock.yaml`, `yarn.lock` or `package-lock.json`. In a monorepo, find the projects that own the changed files and run their targets, not the whole workspace, unless the change is wide. Run the tests that cover the changed files while building, and the repository's full check before opening the PR.

Fix what a formatter or linter can fix; anything else is fixed by hand before the commit. Never skip hooks, and never commit with a failing gate: if one cannot be made to pass, stop and show the user the output and your diagnosis.

## The living docs

### Applying spec changes

`spec-changes.md` is grouped by capability file, `## capabilities/<name>.md`, relative to `docs/product/`. Apply each entry the commit ships:

- **ADDED Requirement: Name:** append the entry's text at the end of the spec's `## Requirements` section, its heading changed to `### Requirement: Name`. A capability file that does not exist is created from `templates/capability.md`, and listed in the product overview's capabilities.
- **MODIFIED Requirement: Name:** replace the requirement's whole section, heading to the last scenario, with the entry's text.
- **REMOVED Requirement: Name:** delete the requirement's section. The reason stays in `spec-changes.md`.
- **RENAMED Requirement: Old → New:** change the heading, and any reference to the old name elsewhere in the living layer.

Never mark progress in `spec-changes.md`: whether an entry is applied is read from the spec.

### The rest of the living layer

- **Architecture:** update `docs/architecture/overview.md` when a commit adds, removes or reshapes a component, a data layout, a contract or an invariant it describes. Present tense, no history.
- **Glossary:** add the terms the story introduces, as the PRD lists them and `design.md` assigns them, to `docs/product/overview.md`.
- **Known limitations:** a commit that leaves a known shortcoming no change plans adds it to the overview's known limitations, with the workaround if there is one.
- **Decisions:** never edit an existing record. A decision made during the build that deserves a record (hard to reverse, surprising, a real trade-off) is a new `proposed` record, after asking the user.

## Direct changes

A request that names no story may ship as a direct change: one PR that edits the living docs itself, with no change folder. Every item must hold, and when in doubt it fails:

1. **One PR within the budget.** Estimate as for a story.
2. **At most one capability spec,** and no capability added or removed.
3. **No contract or migration:** an API, a file format others read, a data migration.
4. **No agreement needed first.** The request states the behavior; nothing in it is still open to debate.
5. **No requirement an open change also edits.** For each requirement the change edits, search `docs/changes/*/spec-changes.md` for a MODIFIED, REMOVED or RENAMED entry with its name. A match makes the work a story in that change. Adding a requirement is fine.

**A revert of a merged PR** ships as a direct change whatever the checklist says, since it returns the docs to a state a review already accepted. It reverts the PR's doc lines with its code, unticks the story's acceptance criteria in `design.md` if the PR was a story, and adds a changelog entry under Removed or Fixed.

A direct PR's doc lines:

- **The spec:** edit the requirement in `docs/product/capabilities/<name>.md` directly, or add one at the end of its `## Requirements` section, with at least one scenario.
- **The changelog:** one entry in `CHANGELOG.md` under `## [Unreleased]`, in the [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) section it belongs to (Added, Changed, Deprecated, Removed, Fixed, Security), in the user's terms. Create the file, with its Keep a Changelog header, if it does not exist.
- **A decision record,** `accepted` once the user agrees in the plan, when the change makes a choice between alternatives or crosses a security or privacy boundary: the trade-off and what was ruled out.

## Capturing the visible outcome

**Find the tool.** Use the end-to-end tool the quality gates found, through its own screenshot and video support: Playwright, Cypress, Selenium or Capybara in a browser, Maestro, Detox or XCUITest on a device, a terminal recorder for a CLI. Read its documentation for the options rather than guessing them. Do not add a tool or a dependency to the repository to get a capture.

**Take the capture:**

- Reach the state the way the story's test does: the same fixture data, the same fixed clock, the same steps. Check the outcome is on screen before capturing it.
- Take before and after with the same data, window size and theme, so the only difference is the change. The before comes from the default branch, in a separate checkout or worktree, never by switching the branch being worked on. A capture taken before the first commit, with the code unchanged, also serves.
- Capture the smallest window that shows the outcome in context. Add a phone-sized one only when the layout differs there.
- Keep a video under about 30 seconds.
- Write captures, and any script made only to take them, outside the repository. Never commit them. Stop any server started for them.

**Attach it.** The image has to render for whoever can read the PR, including in a private repository:

- **GitHub:** `gh pr create` and `gh pr edit` take `--attach <file>` in recent versions; check `--help`. A reference in the body, such as `![alt](./after.png)`, is rewritten to the uploaded file.
- **Another host, or a `gh` without `--attach`:** use the host's own upload if it has one.
- **No way to upload:** give the user the files' full paths and where each goes in the description, and say the PR lacks them. Never upload to a third-party image host, and never commit the files to a branch to get a URL.

## Counting changed lines

The budget counts changed source lines: added plus deleted, not counting tests, docs, lockfiles and generated files. While planning, estimate from the code the story touches. On a branch, measure:

```sh
git diff --numstat <default-branch>...HEAD -- . \
  ':(exclude)docs' ':(exclude)*.md' ':(exclude)*lock*' \
  ':(exclude)**/*.test.*' ':(exclude)**/*.spec.*' ':(exclude)**/__tests__/**' \
  | awk '{ n += $1 + $2 } END { print n + 0 }'
```

Add the repository's own test and generated paths (`e2e/`, `fixtures/`, `dist/`, generated clients) to the exclusions. In a repository whose product is markdown, such as a skill library, its markdown is source: count it.
