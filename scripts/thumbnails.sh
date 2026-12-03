#!/usr/bin/env bash
# Regenerate the images of a package version.
#
# Usage: scripts/thumbnails.sh <package-folder> [all|pages|examples]
#   e.g. scripts/thumbnails.sh volt-internship-ensea/0.3.0
#
# pages:    renders every page of template/main-*.typ at 300 ppi (A4: 2480x3508 px)
#           and copies the pages listed below to thumbnail/thumbnail-<prefix>-<n>.png.
# examples: for every other image of the README (<img src="./thumbnail/<name>.png">),
#           compiles the ```typst code block placed just before it, exactly as
#           written, to thumbnail/<name>.png. The README is the only source of
#           these examples: edit the code there, and keep the image right after it.
# all:      both (default).
set -euo pipefail

dir=${1%/}
mode=${2:-all}
package=$(basename "$(dirname "$dir")")
version=$(basename "$dir")

# Pages of the example shown as thumbnails (the first one is the Typst Universe thumbnail)
case "$package" in
  volt-internship-ensea) prefix=internship pages="1 2 3 4 7 11" ;;
  volt-lab-ensea) prefix=lab pages="1 2" ;;
  *) echo "Unknown package: $package" >&2; exit 1 ;;
esac

# The documents import @preview/<package>:<version>: point it to the local code
cache=$(mktemp -d)
work="$dir/thumbnail/.pages"
trap 'rm -rf "$cache" "$work"' EXIT
mkdir -p "$cache/preview/$package" "$work"
cp -r "$dir" "$cache/preview/$package/$version"

if [ "$mode" = all ] || [ "$mode" = pages ]; then
  main=$(ls "$dir"/template/main-*.typ)
  typst compile --package-cache-path "$cache" --ppi 300 "$main" "$work/{p}.png"
  n=0
  for p in $pages; do
    n=$((n + 1))
    cp "$work/$p.png" "$dir/thumbnail/thumbnail-$prefix-$n.png"
  done
fi

if [ "$mode" = all ] || [ "$mode" = examples ]; then
  # Write each example to $work/<name>.typ, preceded by a line that only frames the image
  awk -v work="$work" '
    /^```typst/ { inblock = 1; code = ""; next }
    inblock && /^```/ { inblock = 0; next }
    inblock { code = code $0 "\n"; next }
    match($0, /<img src="\.\/thumbnail\/[^"]+\.png"/) {
      name = substr($0, RSTART + 22, RLENGTH - 27)
      if (name ~ /^thumbnail-/) next
      if (code == "") { print "No code block before " name ".png" > "/dev/stderr"; exit 1 }
      file = work "/" name ".typ"
      printf "#set page(width: 12cm, height: auto, margin: 8mm)\n%s", code > file
      close(file)
      code = ""
    }
  ' "$dir/README.md"
  for src in "$work"/*.typ; do
    [ -e "$src" ] || continue
    typst compile --root "$dir" --package-cache-path "$cache" --ppi 300 "$src" \
      "$dir/thumbnail/$(basename "${src%.typ}").png"
  done
fi

echo "Images of $package $version regenerated ($mode)."
