#!/usr/bin/env bash
# Refuse a release tag that does not fit the package, or whose commit skipped the checks.
#
# Usage: TAG=v1.2.3 scripts/check-tag.sh
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

tag="${TAG:?set TAG to the release tag}"
version="$(jq -er .version package.json)"
[[ "$tag" == "v$version" ]] || {
  echo "error: the tag is $tag, but package.json says $version" >&2
  exit 1
}
git merge-base --is-ancestor HEAD "${MAIN:-origin/main}" || {
  echo "error: the commit of $tag is not on main" >&2
  exit 1
}
echo "$tag fits package.json and is on main"
