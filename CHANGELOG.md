# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- `delta-defect-triage` investigates a bug with whatever telemetry is connected, recommends a mitigation, reproduces it, and hands a diagnosis with a stated confidence to `delta-implementation` or `delta-requirements`. Version 0.8.0 of the standard adds it to the lifecycle, and lets a bug's tracker item hold its diagnosis.
- `delta-implementation` shows a PR's visible outcome in its description, with screenshots or a short video captured by the repository's own end-to-end tool.

### Changed

- `delta-implementation` builds a probe as a PR with no behavior change and a revert of a merged PR as a direct change without the checklist, and starts a diagnosed bug from its reproduction as the first failing test.
- The review gates in `delta-design`, `delta-implementation` and `delta-onboarding` accept a Plannotator approval given as a global comment, and proceed without asking for approval again in chat.
