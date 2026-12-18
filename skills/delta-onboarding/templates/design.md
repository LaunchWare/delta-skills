# Design: <Name of the change>

> Change: `<id>`. PRD: [prd.md](prd.md). Spec changes: [spec-changes.md](spec-changes.md).

## Durable Decisions

Decisions unlikely to change during implementation, which every slice relies on. Each one
that a future reader would need to know is a `proposed` record in `docs/decisions/`, linked
here.

- **Routes:** ...
- **Schema:** ...
- **Key models:** ...
- **Decisions:** [NNNN Title](../../decisions/NNNN-title.md)

## Slices

Thin vertical slices (tracer bullets). Each cuts through every layer, is demoable or
verifiable on its own, and ships as one PR that also updates the living docs it affects.

Leave out file and function names that later slices will change. Do include durable things:
route paths, schema shapes, model names.

### Slice 1: <Title>

**Objective:** what this slice makes possible, as a user story.

<A paragraph on what the functionality accomplishes.>

**Acceptance criteria**

- [ ] ...

**Spec changes applied:** the `spec-changes.md` entries this slice ships.

**Tracker item:**
