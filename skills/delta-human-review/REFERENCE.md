# delta-human-review reference

## Size

Changed source lines are added plus deleted lines, not counting tests, docs, lockfiles and generated files:

```sh
git diff --numstat <base>...<head> -- . \
  ':(exclude)docs' ':(exclude)*.md' ':(exclude)*lock*' \
  ':(exclude)**/*.test.*' ':(exclude)**/*.spec.*' ':(exclude)**/__tests__/**' \
  | awk '{ n += $1 + $2 } END { print n + 0 }'
git rev-list --count <base>..<head>
```

Add the repository's own test and generated paths to the exclusions. In a repository whose product is markdown, its markdown is source.

## The guide

### Links into the PR

Each link opens the place where the reviewer can comment:

- **A commit:** `https://github.com/<owner>/<repo>/pull/<pr>/commits/<sha>`
- **A file in the PR's Files changed view:** `https://github.com/<owner>/<repo>/pull/<pr>/files#diff-<sha256 of the file path>`
- **A line in it:** the file's link followed by `R<line>` for a line in the new version, or `L<line>` for a deleted line.

The hash is of the path relative to the repository root: `printf '%s' '<path>' | sha256sum | cut -d' ' -f1`.

### Markdown

```markdown
# Review guide: <story title> (#<pr>)

> No agent review is recorded for this PR. ← only when Review focus has no "Agent review" line

## Intent

<The story, and what the PR does to meet its criteria, in two sentences.>

Acceptance criteria: <each, and the commit that meets it>.

## 1. [<commit subject>](<commit link>)

<What the reviewer learns from this commit.> Meets: <criteria>.

- [`<path>`](<file link>): <its change, in a line>.
- Look closely: [<what, and why>](<line link>).

## Risks

- <Accepted risk from Review focus>, at [<path>:<line>](<line link>).
```

### Plannotator

Plannotator takes a guide as JSON, checked against the patch it describes: every file the guide names must be in the patch.

```json
{
  "title": "<story title> (#<pr>)",
  "intent": "<the story, the criteria and what the PR does to meet them; the no-agent-review note first, when it applies>",
  "sections": [
    {
      "title": "1. <commit subject>",
      "overview": "<what the reviewer learns, the criteria it meets, and where to look closely>",
      "diffs": [{ "file": "<path>", "summary": "<its change>" }]
    }
  ]
}
```

End the sections with one titled "Risks", whose overview lists the accepted risks; it holds no diffs. Then, outside the repository:

```sh
git diff <base>...<head> > <dir>/guide.patch
plannotator guide import --guide <dir>/guide.json --patch <dir>/guide.patch --pr <pr url>
plannotator review --guide <id it printed> <pr url>
```

If the import refuses the guide, fix what it names (usually a file missing from the patch, or a path spelled differently) and import again.
