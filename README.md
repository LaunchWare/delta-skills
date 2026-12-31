# delta-skills

A documentation standard and the agent skills that carry it out, so a repository's product and architecture docs stay true as the software changes.

- **[STANDARD.md](STANDARD.md)** is the standard. Start with its first section, The lifecycle.
- **[templates/](templates/)** holds a template for each document the standard defines.
- **[skills/](skills/)** holds the `delta-*` skills. `delta-onboarding`, `delta-requirements`, `delta-design`, `delta-implementation`, `delta-agent-review`, `delta-human-review`, `delta-archive` and `delta-defect-triage` are done; the rest are being built in the open change [first-skills](docs/changes/first-skills/prd.md).

## Install

Install the skills into every agent harness on your machine with Vercel's [`skills` CLI](https://github.com/vercel-labs/skills):

```sh
pnpm dlx skills add LaunchWare/delta-skills -g
```

Leave out `-g` to install into the current project instead, and add `--skill <name>` to install one skill. Nothing requires the CLI: copying a directory from `skills/` into your harness's skills directory installs that skill just as well.

In Claude, add the repository as a plugin marketplace instead. All eight skills install as one plugin, `delta-skills`, which follows `main` with no version to bump. In Claude Code:

```text
/plugin install delta-skills --marketplace LaunchWare/delta-skills
```

In Claude on the web, use "Add marketplace" with `LaunchWare/delta-skills`. Claude Code prefixes the skills with the plugin's name, as in `delta-skills:delta-design`.

## The idea in one paragraph

PRDs and design docs are written to build something, then left to rot while agents keep reading them as truth. delta-skills separates the **living layer** (product overview, capability specs, architecture overview, decisions), which describes the system as it is now and is the only thing that must stay true, from **changes** (PRD, design, spec changes), which record intent and are archived when they ship. Every PR updates the living docs it makes untrue, and a lint catches it when that doesn't happen.

## The lifecycle

| #   | Skill                  | Replaces                                 |
| --- | ---------------------- | ---------------------------------------- |
| 1   | `delta-discovery`      | `architectural-interview`                |
| 2   | `delta-requirements`   | `write-a-prd`                            |
| 3   | `delta-design`         | `prd-to-plan`                            |
| 4   | `delta-implementation` | `do-work`                                |
| 5   | `delta-agent-review`   | `pr-review`                              |
| 6   | `delta-human-review`   | (new)                                    |
| 7   | `delta-archive`        | (new)                                    |
|     | `delta-defect-triage`  | (new), when something breaks             |
|     | `delta-onboarding`     | (new), once per repository               |
|     | `delta-audit`          | the drift part of `improve-architecture` |

## Relationship to delta-v

delta-v is LaunchWare's proprietary software factory. Its verbs run these skills by default: `plan` runs steps 2–3, `review` runs step 5, and `archive` runs step 7, and a repository can replace any verb's prompt. The standard and the skills are open and don't depend on it: you can follow the standard with the skills in any agent harness, or by hand.

## Design principles for the skills

The same as [ai-skills](https://github.com/dpickett/ai-skills):

- **Harness-agnostic:** no harness-specific paths or invocation syntax. A skill ends by naming the next skill in the lifecycle, and never runs it: each stage stays separate, so it can run in its own process.
- **Frontmatter is `name` and `description` only.** The description states the skill's place in the lifecycle.
- **Installable dependencies are declared** in a `## Prerequisites` section, split into required and optional, and each optional one names its fallback.
- **Templates are bundled.** A skill that writes a document keeps a copy of its template, so it works when installed alone. `scripts/sync-skill-templates.sh` keeps the copies in step with `templates/`.

This repository follows its own standard: see [docs/](docs/).

## License

[MIT](LICENSE).
