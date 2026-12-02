#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

version=$(node -p "require('./manifest.json').version")
pkg_version=$(node -p "require('./package.json').version")
if [ "$version" != "$pkg_version" ]; then
  echo "Version mismatch: manifest.json is $version, package.json is $pkg_version" >&2
  exit 1
fi

npm run --silent check

mkdir -p dist
out="dist/deetz-$version.zip"
rm -f "$out"
zip -rq -X "$out" manifest.json src icons LICENSE -x '*.DS_Store'

check_dir=$(mktemp -d)
unzip -q "$out" -d "$check_dir"
reserved=$(cd "$check_dir" && find . -name '_*' ! -name '_locales')
if [ -n "$reserved" ]; then
  echo "Package has names Chrome reserves (starting with _):" >&2
  echo "$reserved" >&2
  rm -f "$out"
  exit 1
fi
if ! DEETZ_EXT_DIR="$check_dir" npm test; then
  echo "Tests failed against the packaged files. $out was not kept." >&2
  rm -f "$out"
  exit 1
fi

echo "Built $out (tested)"
unzip -l "$out" | tail -n +4 | sed '$d' | sed '$d' | awk '{print "  " $4}'
du -h "$out" | awk '{print "Size: " $1}'
