# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- delta-skills can be added to Claude as a plugin marketplace, which installs all eight skills as one plugin, `delta-skills`.
- `delta-archive` closes a change in one PR: it rescopes away the stories the user drops, applies the spec changes no story applied and reports any a PR outside the change edited, accepts the change's decisions, writes the changelog entries and moves the folder to `docs/archive/`, repointing its tracker items. Version 0.9.0 of the standard adds the rescope, deletes dropped proposed decisions rather than superseding them, and lets the changelog come from stories a user or operator would notice.
- `delta-defect-triage` investigates a bug with whatever telemetry is connected, recommends a mitigation, reproduces it, and hands a diagnosis with a stated confidence to `delta-implementation` or `delta-requirements`. Version 0.8.0 of the standard adds it to the lifecycle, and lets a bug's tracker item hold its diagnosis.
- `delta-implementation` shows a PR's visible outcome in its description, with screenshots or a short video captured by the repository's own end-to-end tool.

### Changed

- `delta-design` writes a target design for every change, with the data model as a diagram, the interfaces, security and privacy, failure, scale, rollout and risks where they apply, and has it reviewed before breaking the work into stories. Version 0.10.0 of the standard requires the security and privacy section, and the tables a change adds or changes.
- `delta-implementation` corrects the target design in the PR that departs from it, and `delta-agent-review` reports a departure the PR does not record.
- `delta-implementation` builds a probe as a PR with no behavior change and a revert of a merged PR as a direct change without the checklist, and starts a diagnosed bug from its reproduction as the first failing test.
- The review gates in `delta-design`, `delta-implementation` and `delta-onboarding` accept a Plannotator approval given as a global comment, and proceed without asking for approval again in chat.
