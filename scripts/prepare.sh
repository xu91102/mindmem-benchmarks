#!/usr/bin/env bash
# Assemble the original relative paths outside both checkouts.
set -euo pipefail
umask 077
if (( $# > 1 )); then
  echo "Usage: bash scripts/prepare.sh [path-to-dsh-mindmem]" >&2
  exit 2
fi
work=$(mktemp -d)
if (( $# )); then
  product=$1
  revision=$(git -C "$product" rev-parse --verify 'HEAD^{commit}')
else
  revision=e66e9c69740ebec434cc4aadc48c5cb07f9915d5
  product=$(mktemp -d)
  trap 'rm -rf -- "$product"' EXIT
  git init --bare --quiet "$product"
  git -C "$product" fetch --quiet --depth=1 --no-tags https://github.com/xu91102/dsh-mindmem.git "$revision"
fi
echo "MindMem $revision" >&2
git -C "$product" archive "$revision" -- package.json package-lock.json tsconfig.json src plugins locale tests/fixtures |
  tar -xf - -C "$work"

cd "$(dirname "$0")/.."
git ls-files -z -- research tests tsconfig.bench.json scripts/check.sh scripts/verify.sh |
  tar -cf - --null -T - | tar -xf - -C "$work"
printf '%s\n' "$work"
