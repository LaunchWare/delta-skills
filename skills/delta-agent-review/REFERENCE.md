# delta-agent-review reference

## Reading the PR

With `gh`, in parallel:

```sh
gh pr view <pr> --json title,body,author,baseRefName,headRefName,commits,additions,deletions,changedFiles,reviews,statusCheckRollup
gh pr diff <pr>
gh pr checks <pr>
gh api repos/<owner>/<repo>/pulls/<pr>/comments --paginate
```

Read the commits one by one as well as the whole diff: `git log --reverse -p <base>...<head>`. For each changed file, `git log --oneline -10 -- <file>` shows how it usually changes.

## Dimensions

### Correctness

- Does the code do what the story's acceptance criteria and the spec's scenarios say, including the edge cases they name?
- Error paths, empty and boundary inputs, concurrency and shared state, resources opened and not closed, N+1 queries.
- If a shared interface or behavior changed, are all its callers updated? Is a migration reversible, and does it need a backfill?

### Security

- Authentication and authorization: does new code sit behind the same checks as its neighbors, and does it enforce the access the design's Security and Privacy section states?
- Untrusted input reaching a query, a shell, a file path, a template or a redirect without validation or escaping.
- Secrets, tokens or keys in code, config, logs or fixtures.
- New dependencies: are they maintained, and needed?

### Coherence

- Each commit is one behavior with its tests and doc lines. A commit that mixes unrelated behaviors, or holds only one layer or phase (only tests, only docs), is a finding.
- Every change is accounted for by an acceptance criterion of the story or by a prefactoring commit. A change neither accounts for is out of scope.
- The description's reading guide matches the commits, in order, and its proof matches what CI ran.
- The PR is within the story size budget: about 500 changed source lines, never more than 600, not counting tests, docs, lockfiles or generated files.

### Docs (Tier 2 of the standard)

- **Behavior the docs no longer describe:** from the diff, list the behaviors that changed; for each, find the spec requirement or architecture statement that describes it, and check it still does. Read the docs index first, then only the specs it points to.
- **Spec changes not applied:** each `spec-changes.md` entry the story ships is in the specs, as the standard's Applying the changes section says.
- **A direct change that does not qualify:** for a PR with no story that is not a revert of a merged PR, each item of the standard's direct-change checklist holds: one PR within the budget, at most one capability spec and none added or removed, no contract or migration, behavior settled before the build, and no requirement an open change's `spec-changes.md` modifies, removes or renames. A failed item is a finding that names it. Also check the PR edits the spec, adds its `CHANGELOG.md` entry under `## [Unreleased]`, and has the decision record a choice or a security or privacy trade-off calls for.
- **Target Design:** the tables, interfaces, access rules and limits the PR builds match the Target Design in `design.md`, or the PR corrects it. A departure it does not record is a finding, because later stories build from it.
- **Criteria:** each acceptance criterion the PR meets is ticked in `design.md`, and none it does not meet.
- **The living layer's rules:** present tense, no history, no plans; a new decision is `proposed`, or `accepted` in a direct change; an existing record is not edited.
- A PR whose description says "No behavior change" and that changes behavior is a finding.

### Conventions and tests

- Names, file placement, error handling and logging match the neighboring code; no new pattern where one exists.
- The changed behavior is tested the way comparable features are, including its edge cases, and the tests check behavior, not implementation details.

### CI

- Are the checks passing? If one fails, is the failure caused by this PR? Are checks skipped or pending?

## The report

Prose, never tables: each finding needs room for its argument.

Start with a short paragraph on the PR: its story, size in changed source lines and commits, CI status, and anything already said in review.

Then one heading per finding, most severe first:

```markdown
### BLOCK: <one-line claim>

`path/to/file.ts:123`, commit `<short sha>`

<What is wrong, with the evidence.>

<What it costs: what breaks, for whom, and when.>

<What to do instead, specific enough to act on.>
```

- **BLOCK:** must be fixed before merge: correctness, security, data loss, a requirement the PR made untrue.
- **WARN:** should be fixed: a risk of subtle bugs, drift from the conventions, an incoherent commit.
- **NIT:** safe to skip. Group them under one `### NITs` heading, a short paragraph each.

End with up to three things the PR does well, each saying what makes it good, and the evidence trail: the files read and the commands run, marking the comparison baselines.
