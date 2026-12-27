#!/bin/sh
# Points the formula at a release of dyno:
#
#   ./update.sh v0.5.1
#
# The checksums of the built files come from GitHub. It needs `gh`.

set -eu

tag=$1
formula=Formula/dyno.rb

SUMS=$(gh api "repos/dyno-lang/dyno/releases/tags/$tag" \
    --jq '.assets[] | .name + " " + (.digest | sub("sha256:"; ""))')
export SUMS

awk -v tag="$tag" '
    BEGIN {
        n = split(ENVIRON["SUMS"], line, "\n")
        for (i = 1; i <= n; i++) {
            split(line[i], part, " ")
            sum[part[1]] = part[2]
        }
    }
    / url / {
        sub(/\/download\/v[^\/]*\//, "/download/" tag "/")
        file = $0
        sub(/.*\//, "", file)
        sub(/".*/, "", file)
    }
    / sha256 / { sub(/"[^"]*"/, "\"" sum[file] "\"") }
    { print }
' "$formula" > "$formula.new"
mv "$formula.new" "$formula"
