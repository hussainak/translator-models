#!/usr/bin/env bash
# Downloads every model at the pinned upstream revisions, verifies it, and stores
# it in models/ as parts small enough for jsDelivr (20 MB per file).
# A file `x.gz` becomes `x.gz.0`, `x.gz.1`, ...; concatenate the parts to restore it.
set -euo pipefail
cd "$(dirname "$0")"

SOURCES=(
  dkaraush/tinyasr@388ffb2eb7d3ba39d9c6b39272f2d6a47b1dc454
  dkaraush/tinytranslate@7a5531ca12c0712394664dd7dc9f94d888c9a6c5
)
rm -rf models && mkdir models && cd models

fetch() { # url, git blob id
  local name; name=$(basename "$1")
  curl -sfL --retry 5 --retry-all-errors -o "$name" "$1"
  [[ "$(git hash-object --no-filters "$name")" == "$2" ]] || { echo "corrupt: $name" >&2; exit 1; }
  split --bytes=19M --numeric-suffixes --suffix-length=1 "$name" "$name."
  rm "$name"
}
export -f fetch

for source in "${SOURCES[@]}"; do
  repo=${source%@*} rev=${source#*@}
  gh api "repos/$repo/git/trees/$rev?recursive=1" \
    --jq '.tree[] | select(.path | test("^models/.*\\.gz$")) | "\(.path) \(.sha)"' |
    sed "s|^|https://raw.githubusercontent.com/$repo/$rev/|" |
    xargs -P 8 -L 1 bash -c 'fetch "$0" "$1"'
done
echo "$(ls | wc -l) parts, $(du -sh . | cut -f1)"
