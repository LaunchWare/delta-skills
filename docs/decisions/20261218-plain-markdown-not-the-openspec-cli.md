# A Plain-Markdown Convention, Not the OpenSpec CLI

| Status        | accepted                                               |
| :------------ | :----------------------------------------------------- |
| Date          | 2026-12-18                                             |
| Change        | none (recorded at founding, from the design interview) |
| Supersedes    | none                                                   |
| Superseded by | none                                                   |

## Context

OpenSpec's model (living specs, change folders, ADDED/MODIFIED/REMOVED deltas merged at archive) fits the problem. The skills are harness-agnostic and installed into several agents, and client repositories shouldn't need a new tool.

## Decision

Adopt OpenSpec's ideas as a plain-markdown convention: capability specs with SHALL requirements and scenarios, change folders, and mechanical spec-change entries. Depend on no CLI or slash commands. Deterministic steps are scripts in this repository.

## Alternatives Considered

- **The OpenSpec CLI:** another dependency to install in every client repository, and tied to its own command set.
- **Kiro or Spec Kit:** strong at requirements → design → tasks, weaker at keeping specs alive afterward.

## Consequences

- This repository maintains its own templates, scripts and standard.
- A repository can follow the standard by hand, with no tools.
