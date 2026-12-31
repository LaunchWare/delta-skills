# Design: <Name of the change>

> Change: `<id>`. PRD: [prd.md](prd.md). Spec changes: [spec-changes.md](spec-changes.md).

## Durable Decisions

Decisions unlikely to change during implementation, which every story relies on. Only a consequential one (hard to reverse, surprising without context, and the result of a real trade-off) is a `proposed` record in `docs/decisions/`, linked here; the rest are lines.

- **Routes:** ...
- **Schema:** ...
- **Key models:** ...
- **Test seams:** the interfaces the change is tested through, as few and as high as possible
- **Decisions:** [Title](../../decisions/YYYYMMDD-title.md)

## Target Design

The system as it will be once the change is built, in enough detail to review before any code is written. Start with how it differs from the architecture overview today, or say that the structure does not change. Then one section for each topic below that the change touches; leave out the others, except Security and Privacy, which every design has. A story whose build departs from this section corrects it in the same PR, because later stories rely on it. When the change is archived, what was built is written into the architecture overview.

### Components and Flow

The parts involved and how a request, job or event moves through them. A diagram when three or more parts take part.

### Data Model

```mermaid
erDiagram
  EXISTING_TABLE ||--o{ NEW_TABLE : "has"
  NEW_TABLE {
    text id PK
    text existing_table_id FK
    timestamp published_at "null until published"
  }
```

| Table | Column | Type | Rules |
| :-- | :-- | :-- | :-- |
| `new_table` | `published_at` | timestamp, nullable | <what the diagram cannot show: defaults, uniqueness, checks> |

- **Indexes:** each with the query it serves.
- **Deletion:** what happens to these rows, and to anything stored outside the database, when each parent is deleted.
- **Migration:** what happens to existing rows, and whether it is safe while the old version is still running.
- **States:** when something moves through stages, each stage, what moves it to the next and who may do that. A `stateDiagram-v2` when there are three or more.

### Interfaces

| Operation | Who may call it | Takes | Returns | Refuses when |
| :-- | :-- | :-- | :-- | :-- |
| <route, procedure, event or job> | ... | ... | ... | ... |

### Security and Privacy

| Who | May | May not | Enforced by |
| :-- | :-- | :-- | :-- |
| <each role, and someone signed out> | ... | ... | <the check, on the server> |

- **Untrusted input:** what comes from outside, and how it is limited and checked.
- **Sensitive data:** what is stored, sent to others or logged, who can see it, and when it is deleted.
- **Abuse:** what someone could do with this on purpose, and what stops them.
- **Accepted risks:** what is left open, and why.

A change that opens no new access, input or data says so in one sentence instead.

### Failure and Concurrency

What happens when each step fails, repeats or races another, and how it recovers.

### Scale and Limits

| What grows | Expected | At ten times that |
| :-- | :-- | :-- |
| <rows, files, members, messages> | <a number, and where it comes from> | <what still holds, and what breaks first> |

Each list that needs paging, and each limit the system enforces.

### Rollout

The order things deploy in, flags, clients still on an old version, what to watch, and how to turn it off.

### Risks and Dependencies

- **<What could prove the design wrong>:** how to find out early, and the fallback.
- **Needs <a story in another change, a decision, or something from a person>:** which part of this change waits for it.

## Stories

The work, in the order it is built: user stories, bugs and chores, the same kinds of item a tracker holds. Each story names the stories that block it; stories with no blocker between them can be built in parallel. Each story ships as one PR that also updates the living docs it affects, and is demoable or verifiable on its own once merged. Size each to be reviewed as one piece: at most about three days, and about 500 changed lines of source, never more than 600.

Leave out file and function names that later stories will change. Do include durable things: route paths, schema shapes, model names.

### User story: <Title>

**Blocked by:** none, or the stories that must merge first.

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

**Blocked by:** none, or the stories that must merge first.

**What happens:** <the behavior today>. **What should happen:** <the expected behavior>.

**To reproduce:** <the steps, or the conditions it needs>.

#### Acceptance Criteria

- [ ] ...

**Spec changes applied:** the entries this story ships, or none.

**Tracker item:**

### Chore: <Title>

**Blocked by:** none, or the stories that must merge first.

**Why:** <what it enables or prevents; a chore has no user-facing outcome of its own>.

#### Acceptance Criteria

- [ ] ...

**Tracker item:**
