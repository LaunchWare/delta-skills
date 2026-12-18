#!/bin/sh
# Copy templates/ into every skill that bundles them, so each skill works when
# installed alone. A skill opts in by having a templates/ directory; every file
# already in it, and its markdownlint config, is refreshed from the repository's
# templates/.
#
#   scripts/sync-skill-templates.sh          refresh the bundled copies
#   scripts/sync-skill-templates.sh --check  exit 1 if any copy is out of date

set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
check=false
[ "${1:-}" = "--check" ] && check=true
stale=0

for dir in "$root"/skills/*/templates; do
  [ -d "$dir" ] || continue
  for copy in "$dir"/*.md "$dir"/.markdownlint.jsonc; do
    [ -e "$copy" ] || continue
    source="$root/templates/$(basename "$copy")"
    if [ ! -f "$source" ]; then
      echo "no source for ${copy#"$root"/}" >&2
      stale=1
      continue
    fi
    if ! cmp -s "$source" "$copy"; then
      if $check; then
        echo "out of date: ${copy#"$root"/}" >&2
        stale=1
      else
        cp "$source" "$copy"
        echo "updated: ${copy#"$root"/}"
      fi
    fi
  done
done

exit "$stale"
