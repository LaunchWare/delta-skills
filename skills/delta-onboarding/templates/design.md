# Design: <Name of the change>

> Change: `<id>`. PRD: [prd.md](prd.md). Spec changes: [spec-changes.md](spec-changes.md).

## Durable Decisions

Decisions unlikely to change during implementation, which every slice relies on. Each one that a future reader would need to know is a `proposed` record in `docs/decisions/`, linked here.

- **Routes:** ...
- **Schema:** ...
- **Key models:** ...
- **Decisions:** [Title](../../decisions/YYYYMMDD-title.md)

## Target Design

Only when the change alters the system's structure: the components, data layout, contracts or lifecycle as they will be once the change is built, and how they differ from the architecture overview today. Leave this section out when the structure does not change. When the change is archived, what was built is written into the architecture overview.

## Slices

Thin vertical slices (tracer bullets). Each cuts through every layer, is demoable or verifiable on its own, and ships as one PR that also updates the living docs it affects.

Leave out file and function names that later slices will change. Do include durable things: route paths, schema shapes, model names.

### Slice 1: <Title>

**Objective:** what this slice makes possible, as a user story.

<A paragraph on what the functionality accomplishes.>

#### Acceptance Criteria

Ticked in the PR that meets them.

- [ ] ...

**Spec changes applied:** the `spec-changes.md` entries this slice ships.

**Tracker item:**
