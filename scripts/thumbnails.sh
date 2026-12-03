#!/usr/bin/env bash
# Regenerate the thumbnails of a package version from its example document.
#
# Usage: scripts/thumbnails.sh <package-folder>
#   e.g. scripts/thumbnails.sh volt-internship-ensea/0.3.0
#
# - renders every page of template/main-*.typ at 300 ppi (A4: 2480x3508 px);
# - copies the pages listed below to thumbnail/thumbnail-<prefix>-<n>.png;
# - compiles every thumbnail/*.typ (the README examples of the custom functions)
#   to a PNG of the same name.
set -euo pipefail

dir=${1%/}
package=$(basename "$(dirname "$dir")")
version=$(basename "$dir")

# Pages of the example shown as thumbnails (the first one is the Typst Universe thumbnail)
case "$package" in
  volt-internship-ensea) prefix=internship pages="1 2 3 4 7 11" ;;
  volt-lab-ensea) prefix=lab pages="1 2" ;;
  *) echo "Unknown package: $package" >&2; exit 1 ;;
esac

# The example imports @preview/<package>:<version>: point it to the local code
cache=$(mktemp -d)
pages_dir="$dir/thumbnail/.pages"
trap 'rm -rf "$cache" "$pages_dir"' EXIT
mkdir -p "$cache/preview/$package" "$pages_dir"
cp -r "$dir" "$cache/preview/$package/$version"

main=$(ls "$dir"/template/main-*.typ)
typst compile --package-cache-path "$cache" --ppi 300 "$main" "$pages_dir/{p}.png"

n=0
for p in $pages; do
  n=$((n + 1))
  cp "$pages_dir/$p.png" "$dir/thumbnail/thumbnail-$prefix-$n.png"
done

for src in "$dir"/thumbnail/*.typ; do
  [ -e "$src" ] || continue
  typst compile --root "$dir" --package-cache-path "$cache" --ppi 300 "$src" "${src%.typ}.png"
done

echo "Thumbnails of $package $version regenerated."
