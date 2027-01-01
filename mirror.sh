#!/usr/bin/env bash
# Downloads every model at the pinned upstream revisions and verifies it.
# Usage: ./mirror.sh <output-directory>      (needs gh, curl, git)
set -euo pipefail

SOURCES=(
  dkaraush/tinyasr@388ffb2eb7d3ba39d9c6b39272f2d6a47b1dc454
  dkaraush/tinytranslate@7a5531ca12c0712394664dd7dc9f94d888c9a6c5
)
mkdir -p "$1" && cd "$1"

fetch() { # url, git blob id
  local name; name=$(basename "$1")
  curl -sfL --retry 5 --retry-all-errors -o "$name" "$1"
  [[ "$(git hash-object --no-filters "$name")" == "$2" ]] || { echo "corrupt: $name" >&2; exit 1; }
}
export -f fetch

for source in "${SOURCES[@]}"; do
  repo=${source%@*} rev=${source#*@}
  gh api "repos/$repo/git/trees/$rev?recursive=1" \
    --jq '.tree[] | select(.path | test("^models/.*\\.gz$")) | "\(.path) \(.sha)"' |
    sed "s|^|https://raw.githubusercontent.com/$repo/$rev/|" |
    xargs -P 8 -L 1 bash -c 'fetch "$0" "$1"'
done
sha256sum -- *.gz > SHA256SUMS
echo "$(ls -- *.gz | wc -l) files, $(du -sh . | cut -f1)"
