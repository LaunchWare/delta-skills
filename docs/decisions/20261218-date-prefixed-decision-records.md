# Decision Records Are Named by Date, Not Sequence Number

| Status        | superseded                                              |
| :------------ | :------------------------------------------------------ |
| Date          | 2026-12-18                                              |
| Change        | `first-skills`                                          |
| Supersedes    | none                                                    |
| Superseded by | 20261218-decision-records-dated-when-made-at-onboarding |

## Context

Decision records were numbered `NNNN-<title>.md`. Several people, and several agents on parallel branches, write records in the same repository. Two branches cut from the same main both take the next number, and the clash only shows at merge, after links to the number have been written.

## Decision

Records are named `YYYYMMDD-<title>.md`, dated the day the record is written, and are referred to by the full file name stem. The Date row inside the record is the date the decision was made, which can be earlier (for example, when onboarding records decisions from an older document).

## Alternatives Considered

- **Sequence numbers (`0001`):** collide across branches; renumbering at merge breaks links.
- **A full timestamp (`YYYYMMDDHHMM`):** orders records within a day, which nothing needs; supersession already records the order that matters. Longer names for no gain.
- **`YYYYDDMM`:** does not sort chronologically.

## Consequences

- File names cannot collide unless two records on the same day have the same title.
- Order within a single day is not recorded.
- References are longer than a four-digit number, but stay correct.
