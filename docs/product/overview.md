# delta-skills

A documentation standard, plus the skills that carry it out, for keeping a repository's product and architecture docs true as the software changes.

## Vision

AI-assisted development produces documents fast, and they go stale just as fast. delta-skills separates the docs that must stay true (the living layer) from the docs that only record intent (changes), and makes keeping the living layer true part of every PR. A person can follow it by hand, with agent skills, or through a tool that runs the skills, such as delta-v, LaunchWare's proprietary software factory.

## Users

- **The developer running the lifecycle by hand:** shapes changes, builds their stories and keeps docs current, with the `delta-*` skills in any agent harness.
- **delta-v:** LaunchWare's proprietary software factory. Its verbs run the skills by default, and a repository can replace a verb's prompt. The standard and the skills are open and do not depend on it.
- **Client teams:** adopt the standard in their own repositories, with or without the skills or delta-v.

## Capabilities

- [Change lifecycle](capabilities/change-lifecycle.md): the `delta-*` skills that take a change from a shaped problem or a diagnosed bug to an archived record, each doing one stage and handing off to the next.
- [Templates](capabilities/templates.md): one template for each document the standard defines.

## Non-goals

- A CLI or framework that a repository must install to follow the standard.
- A mechanism for overriding skills. Customization happens in delta-v's per-verb prompts ([decision](../decisions/20261218-per-verb-prompts-not-skill-overrides.md)).
- Declaring which code each spec covers ([decision](../decisions/20261218-no-coverage-globs-on-specs.md)).
- Writing documentation content into issue trackers ([decision](../decisions/20261218-repository-is-the-source-of-truth.md)).

## Known limitations

None recorded.

## Glossary

- **Living layer:** the docs that describe the system as it is now: product overview, capability specs, architecture overview and decisions.
- **Change:** a unit of planned work, recorded in `docs/changes/<id>/`. Archived once it ships, and never edited after that.
- **Capability:** something the system does that a user or another system relies on. Not a feature or a ticket.
- **Requirement:** a SHALL statement in a capability spec, with at least one scenario.
- **Spec changes:** the exact edits a change makes to the capability specs, in `spec-changes.md`.
- **Decision:** an architecture decision record in `docs/decisions/`, with a status of proposed, accepted or superseded.
- **Direct change:** a small behavior change shipped as one PR that edits the living docs itself, with no change folder. _Avoid:_ small change, quick fix, fast path.
- **Story:** a user story, bug or chore in a change's design, which ships as one PR. _Avoid:_ slice, ticket, task.
- **Diagnosis:** what `delta-defect-triage` finds about a bug: its impact, how to reproduce it, and its cause, stated as confirmed, probable or unknown.
- **Mitigation:** a change that reduces a bug's harm before its cause is known. _Avoid:_ fix, for anything that leaves the cause in place.
- **Verb:** a unit of SDLC work delta-v, LaunchWare's proprietary software factory, performs, such as `plan` or `review`.
