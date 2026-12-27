#!/bin/sh
# Points the formula at a release of dyno:
#
#   ./update.sh v0.5.1
#
# The checksums of the built files come from GitHub, and the source is
# downloaded once for its own. It needs `gh`.

set -eu

tag=$1
repo=dyno-lang/dyno
formula=Formula/dyno.rb

SUMS=$(gh api "repos/$repo/releases/tags/$tag" \
    --jq '.assets[] | .name + " " + (.digest | sub("sha256:"; ""))')
SOURCE=$(curl -fsSL "https://github.com/$repo/archive/refs/tags/$tag.tar.gz" |
    shasum -a 256 | cut -d' ' -f1)
export SUMS SOURCE

awk -v tag="$tag" '
    BEGIN {
        n = split(ENVIRON["SUMS"], line, "\n")
        for (i = 1; i <= n; i++) {
            split(line[i], part, " ")
            sum[part[1]] = part[2]
        }
    }
    /^  version / { sub(/"[^"]*"/, "\"" substr(tag, 2) "\"") }
    / url / {
        sub(/\/download\/v[^\/]*\//, "/download/" tag "/")
        sub(/\/tags\/v[^"]*\.tar\.gz/, "/tags/" tag ".tar.gz")
        file = $0
        sub(/.*\//, "", file)
        sub(/".*/, "", file)
        # the source has no name of its own in the release
        want = (file in sum) ? sum[file] : ENVIRON["SOURCE"]
    }
    / sha256 / { sub(/"[^"]*"/, "\"" want "\"") }
    { print }
' "$formula" > "$formula.new"
mv "$formula.new" "$formula"
