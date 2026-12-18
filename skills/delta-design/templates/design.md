# Design: <Name of the change>

> Change: `<id>`. PRD: [prd.md](prd.md). Spec changes: [spec-changes.md](spec-changes.md).

## Durable Decisions

Decisions unlikely to change during implementation, which every story relies on. Each one that a future reader would need to know is a `proposed` record in `docs/decisions/`, linked here.

- **Routes:** ...
- **Schema:** ...
- **Key models:** ...
- **Decisions:** [Title](../../decisions/YYYYMMDD-title.md)

## Target Design

Only when the change alters the system's structure: the components, data layout, contracts or lifecycle as they will be once the change is built, and how they differ from the architecture overview today. Leave this section out when the structure does not change. When the change is archived, what was built is written into the architecture overview.

## Stories

The work, in the order it is built: user stories, bugs and chores, the same kinds of item a tracker holds. Each story ships as one PR that also updates the living docs it affects, and is demoable or verifiable on its own once merged.

Leave out file and function names that later stories will change. Do include durable things: route paths, schema shapes, model names.

### User story: <Title>

**As a** <role>\
**I want to** <do something>\
**So that** <outcome>

<A paragraph on what the functionality accomplishes, and what it leaves to later stories.>

#### Acceptance Criteria

Functional outcomes a user or another system can observe, never a screen element or an implementation detail. Ticked in the PR that meets them.

- [ ] ...

**Spec changes applied:** the `spec-changes.md` entries this story ships.

**Tracker item:**

### Bug: <Title>

**What happens:** <the behavior today>. **What should happen:** <the expected behavior>.

**To reproduce:** <the steps, or the conditions it needs>.

#### Acceptance Criteria

- [ ] ...

**Spec changes applied:** the entries this story ships, or none.

**Tracker item:**

### Chore: <Title>

**Why:** <what it enables or prevents; a chore has no user-facing outcome of its own>.

#### Acceptance Criteria

- [ ] ...

**Tracker item:**
