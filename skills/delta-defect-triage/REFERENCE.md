# delta-defect-triage reference

## Finding evidence sources

Look for a source of each kind among the connected tools, including any the harness loads on demand, then the authenticated command-line tools, then the repository's own documentation of where its telemetry lives. Prefer a connected tool over a command line. Confirm with one cheap read that it reaches the right organization, project and environment.

| Evidence | What it answers |
| --- | --- |
| Error tracking | The stack trace, first and last seen, count, users affected, release |
| Logs | What the system did around one failure, joined by request or trace id |
| Traces and profiles | Which component was slow or failed, and what it called |
| Metrics | When it started, how wide it is, whether it is growing |
| Deploys, releases and CI | What changed just before the first occurrence |
| Feature flags and configuration | Which users took which path |
| Session replays and support tickets | What the user did, in what order, and what they saw |
| Tracker and `git log` | Whether it is known, and whether it was fixed before |

- **Start narrow:** one failure, a short window around it, the strongest identifier available. Widen the window first, then the filter.
- **Use the same clock.** Convert every time to UTC.
- **Finding nothing is weak evidence.** Check that the source records this kind of event, keeps it that long and does not sample it away.
- **Read, don't trigger.** A tool that offers both reads and writes is used only for its reads. If you cannot tell which a call is, do not make it.
- **An automated root-cause suggestion is a hypothesis.** Test it like any other.

## The investigation log

A file outside the repository, kept as the work happens, so a hypothesis is never tested twice and the work survives a lost context:

```text
<UTC time> OBSERVED  <fact> (<source: link, query or command>)
<UTC time> HYPOTHESIS H2: <cause>. Predicts <what would be seen>; wrong if <what would not>.
<UTC time> TESTED    H2: <what was done> → <result>. Ruled out / supported.
<UTC time> CHANGED   <anything altered locally, and how to undo it>
```

Keep facts apart from inferences. Example: "`H2: the retry sends a stale token. Predicts every failure follows a refresh within 60 seconds; wrong if any failure has no refresh before it.`"

## Mitigations

Only code mitigations are recommended for a skill to build. Match the mitigation to the failure:

| Mitigation | Fits when | Check first |
| --- | --- | --- |
| Revert the suspect commit | It began with a known merge | No migration or data written since depends on it; what else it takes away |
| Turn the feature off in code | One feature fails and the rest can work without it | What users see instead, and whether other code relies on it |
| Reject or skip the bad input | One kind of input triggers it | That it is not discarded silently, and can be recovered |
| Pin or restore a dependency | It began with an upgrade | Whether the old version has a known vulnerability |

If the team could act faster on the live system, such as rolling back a deploy or turning off a flag, say that the option exists and leave it to them and their own procedure. Never run it.

A revert of a merged PR ships as a direct change without the checklist; the other mitigations must pass it. If no mitigation is safer than the bug, say so. Never invent a new degraded mode in the middle of an incident.

## Reproducing

Choose the first that can show the symptom:

1. A failing automated test, at the lowest level that still shows it.
2. A request or command against a local instance.
3. A scripted run of the user interface with the repository's end-to-end tool.
4. A captured input or trace, stripped of personal data, replayed locally.
5. A loop, a stress run or generated inputs, for a failure that is intermittent.
6. Written steps a person follows.

**Intermittent failures.** Measure the failure rate before and after each change, over enough runs to tell the difference; one passing run proves nothing. Vary timing, order, concurrency, time zone, locale and clock.

**When it will not reproduce,** compare the failing environment with yours, one difference at a time: version, configuration, flags, data shape and volume, permissions, platform, network, cache and time.

**Bisecting.** Use a separate worktree, never the branch in use: `git bisect start <bad> <good>`, then `git bisect run <check>`. Read the commit it finds; it may only have exposed an older fault.

**A reproduction that needs a test** is not committed. Put its steps or a short snippet in the tracker item, so `delta-implementation` can write it as the first failing test.

## Choosing the route

Use the first row that fits:

| Finding | Next |
| --- | --- |
| Works as the spec says, and the user wants it different | `delta-requirements` |
| The cause is outside the repository: a provider, infrastructure, one user's data | The owner, with the evidence. If the code should have tolerated it, continue down the table for that part |
| The fix edits a requirement an open change's `spec-changes.md` modifies, removes or renames | A `### Bug:` story in that change's `design.md`, through `delta-design` |
| The expected behavior is open to debate, or the fix needs a contract, a migration, more than one capability spec or more than one PR | `delta-requirements` |
| The cause is probable or unknown | `delta-implementation`, for the probes only, as a PR with no behavior change. Triage resumes when they report |
| The code breaks a requirement | `delta-implementation`, as a direct change |
| The spec is silent, and the expected behavior is not in doubt | `delta-implementation`, as a direct change that adds the requirement or scenario |

`delta-implementation` makes the final check of a direct change against the standard's checklist. A bug the user chooses not to fix is a known limitation: propose the bullet for the product overview, and leave the edit to the user or the next PR.

## The tracker item

The tracker is GitHub Issues when the git remote is on GitHub, unless the documentation section of `AGENTS.md` names another. Use the connected tool for another tracker, or print the text if there is none.

A bug's item holds the problem and the evidence for its cause. It proposes no design: a one-line direction for the fix is enough.

```markdown
**What happens:** <the behavior today>. **What should happen:** <the expected behavior, and the requirement that says so, or "the spec is silent">.

**Impact:** <who, how many, since when, and whether it is mitigated>.

**To reproduce:** <the steps or snippet, or "not reproduced", and what was tried>.

**Cause (confirmed / probable / unknown):** <X fails because Y, with file and line>.

**Evidence:** <links to telemetry, commits and code>. **Ruled out:** <hypotheses, and what ruled each out>.

**Still unproven:** <the missing evidence, and the probe that would supply it>. Left out when confirmed.

**Next:** <the skill, and the direction of the fix or the probe>.
```

Before showing it, check that:

- Every claim has evidence, and inferences are marked as such.
- It contains no personal data, secrets or raw payloads, and in a public repository no internal links or exploit detail ([SKILL.md](SKILL.md#limits)). A security vulnerability gets no item at all.
- Someone who was not here could reproduce the bug from it.

On GitHub, confirm the target with `gh repo view --json nameWithOwner`; in a fork, ask first. Search with `gh issue list --state all --search "<words>"`. For an existing item, add the diagnosis as a comment (`gh issue comment <number> --body-file <file>`) and leave the reporter's words as they are. A closed item for the same bug is a regression: comment on it and reopen it (`gh issue reopen <number>`) rather than filing a new one. Otherwise use `gh issue create --title "<the wrong behavior>" --label bug --body-file <file>`, leaving out `--label` if the repository has no such label.
