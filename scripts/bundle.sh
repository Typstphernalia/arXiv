#!/usr/bin/env bash
# Copy the files that belong in a release to
# DEST/preview/arxiv-unofficial/VERSION, replacing what is there.
#
# DEST can be any folder that you then use as TYPST_PACKAGE_PATH, or the
# `packages` folder of a typst/packages checkout.
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "usage: scripts/bundle.sh DEST" >&2
  exit 2
fi
mkdir -p "$1"
dest=$(cd "$1" && pwd)
cd "$(dirname "$0")/.."

name=$(sed -n 's/^name = "\(.*\)"$/\1/p' typst.toml)
version=$(sed -n 's/^version = "\(.*\)"$/\1/p' typst.toml)
target="$dest/preview/${name:?}/${version:?}"

rm -rf "$target"
mkdir -p "$target"
cp -R typst.toml README.md LICENSE-* thumbnail.png src assets template docs "$target"
echo "$target"
