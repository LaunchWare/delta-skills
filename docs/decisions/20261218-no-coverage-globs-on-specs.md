# No Coverage Globs on Capability Specs

| Status        | accepted                                               |
| :------------ | :----------------------------------------------------- |
| Date          | 2026-12-18                                             |
| Change        | none (recorded at founding, from the design interview) |
| Supersedes    | none                                                   |
| Superseded by | none                                                   |

## Context

Detecting drift needs some idea of which specs a code change affects. One option was a `covers:` glob in each spec's frontmatter.

## Decision

Specs don't declare the code they cover. The structural lint warns when source changes and nothing under docs/ does. The review model reads the diff and the docs index (one summary line per spec) and picks the specs to read. Naming a spec after its package is encouraged, never required.

## Alternatives Considered

- **`covers:` globs per spec:** too much ceremony, and the globs would go stale themselves.

## Consequences

- Drift detection is cruder at Tier 1 and depends on the model at Tier 2.
- Each spec needs a good one-sentence summary, because the index is built from it.
