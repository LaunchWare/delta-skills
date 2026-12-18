# Decision Records Are Named by Date; Onboarded Records by the Date Decided

| Status        | accepted                                |
| :------------ | :-------------------------------------- |
| Date          | 2026-12-18                              |
| Change        | `first-skills`                          |
| Supersedes    | 20261218-date-prefixed-decision-records |
| Superseded by | none                                    |

## Context

Decision records are named `YYYYMMDD-<title>.md`, dated the day the record is written, so records written on parallel branches never collide. Onboarding writes dozens of records in one day for decisions made over months. Dated by the day they were written, they would all share one date, and the folder would lose the order in which the decisions were made.

## Decision

Records are named `YYYYMMDD-<title>.md` and referred to by the full file name stem. A record written in the normal course of a change is dated the day it is written. A record written during onboarding, for a decision made earlier, is dated by when the decision was made: the same date as its Date row.

## Alternatives Considered

- **Sequence numbers (`0001`):** collide across branches; renumbering at merge breaks links.
- **Always the day written, including onboarding:** every onboarded record gets the same date, and the folder no longer shows the order decisions were made in.
- **Always the day decided:** a decision made on one branch and recorded weeks later on another could sort before records it depends on, and the date would need to be argued.
- **A full timestamp (`YYYYMMDDHHMM`), or `YYYYDDMM`:** the first adds nothing supersession doesn't already record; the second does not sort.

## Consequences

- Onboarded records sort among themselves in the order they were decided.
- Two onboarded records decided the same day with the same title would collide; titles differ in practice.
- Order within a single day is not recorded.
