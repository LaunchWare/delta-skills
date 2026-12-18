# delta-v Customizes Per-Verb Prompts; No Skill-Override Layer

| Status        | accepted                                               |
| :------------ | :----------------------------------------------------- |
| Date          | 2026-12-18                                             |
| Change        | none (recorded at founding, from the design interview) |
| Supersedes    | none                                                   |
| Superseded by | none                                                   |

## Context

delta-v should ship opinionated defaults that a repository can extend, modify or replace. One design had the standard define an override folder that every skill checks.

## Decision

Each delta-v verb has a default prompt that uses these skills. A repository can supply its own prompt for a verb, with or without skills. The skills and the standard have no override mechanism.

## Alternatives Considered

- **A standard-owned override folder that every skill resolves:** overengineered for the need.
- **delta-v reimplements the standard in its own code:** two implementations of one procedure would drift.

## Consequences

- A repository's custom prompt applies only when delta-v runs the verb. Skills run by hand use the defaults.
- Improving a skill improves delta-v's default behavior.
