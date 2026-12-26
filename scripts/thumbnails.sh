#!/usr/bin/env bash
# Regenerate the images of a package version.
#
# Usage: scripts/thumbnails.sh <package-folder> [all|pages|examples]
#   e.g. scripts/thumbnails.sh volt-internship-ensea/0.3.0
#
# pages:    renders every page of template/main-*.typ at 300 ppi (A4: 2480x3508 px)
#           and copies the pages listed below to thumbnail/thumbnail-<prefix>-<n>.png.
# examples: for every other image of the README (<img src="./thumbnail/<name>.png">),
#           compiles the ```typst code block placed just before it to
#           thumbnail/<name>.png. The README is the only source of these examples:
#           edit the code there, and keep the image right after it.
#           - A line "// ... (see Example above)" in the code is replaced by the
#             mandatory template parameters defined below (example-params).
#           - A comment "<!-- crop: <page> <from> <height>; ... -->" between the code
#             and the image keeps only these parts of the rendered A4 pages, stacked
#             (e.g. "4 2.3cm 2.5cm" = page 4, from 2.3cm below its top edge, 2.5cm high).
#             Without it, the code is rendered on a single page framed to its content.
# all:      both (default).
set -euo pipefail

usage="Usage: scripts/thumbnails.sh <package-folder> [all|pages|examples]"
dir=${1:?"$usage"}
dir=${dir%/}
mode=${2:-all}
case "$mode" in
  all | pages | examples) ;;
  *) echo "$usage" >&2; exit 1 ;;
esac
package=$(basename "$(dirname "$dir")")
version=$(basename "$dir")

# Pages of the example shown as thumbnails (the first one is the Typst Universe thumbnail),
# and the parameters that replace "// ... (see Example above)" in the README examples
case "$package" in
  volt-internship-ensea)
    prefix=internship pages="1 2 3 4 8 11"
    example_params='  company-logo: image("/template/media/logo.png", alt: "Logo de l'"'"'entreprise"),
  authors: ("Jean DUPONT",),
  student-info: [Élève ingénieur en X#super[ème] année],
  title: [Titre du rapport de stage],
  internship-details: [Stage effectué au sein de la société *TechSolutions*.],
  acknowledgements: [#lorem(40)],
  enable-list-figures: false,
  enable-bibliography: false,
  enable-appendices: false,'
    ;;
  volt-lab-ensea) prefix=lab pages="1 2" example_params='' ;;
  *) echo "Unknown package: $package" >&2; exit 1 ;;
esac

if [ ! -d "$dir" ]; then
  echo "No such version folder: $dir" >&2; exit 1
fi
# A version with a release tag is published: its images must not change
if git -C "$dir" rev-parse -q --verify "refs/tags/$package/v$version" > /dev/null; then
  echo "$package $version is published (tag found): images not regenerated" >&2; exit 1
fi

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
  # Write each example to $work/<name>.typ, and its crop specification to $work/<name>.crop
  printf '%s\n' "$example_params" > "$work/example-params"
  awk -v work="$work" -v params="$work/example-params" '
    /^```typst/ { inblock = 1; code = ""; crop = ""; next }
    inblock && /^```/ { inblock = 0; next }
    inblock {
      if ($0 ~ /^ *\/\/ \.\.\. \(see Example above\)$/) {
        while ((getline line < params) > 0) code = code line "\n"
        close(params)
      } else code = code $0 "\n"
      next
    }
    match($0, /<!-- crop: [^>]* -->/) { crop = substr($0, RSTART + 11, RLENGTH - 15); next }
    match($0, /<img src="\.\/thumbnail\/[^"]+\.png"/) {
      name = substr($0, RSTART + 22, RLENGTH - 27)
      if (name ~ /^thumbnail-/) next
      if (code == "") { print "No code block before " name ".png" > "/dev/stderr"; exit 1 }
      file = work "/" name ".typ"
      if (crop == "") printf "#set page(width: 12cm, height: auto, margin: 8mm)\n%s", code > file
      else { printf "%s", code > file; print crop > (work "/" name ".crop"); close(work "/" name ".crop") }
      close(file)
      code = ""; crop = ""
    }
  ' "$dir/README.md"

  for src in "$work"/*.typ; do
    [ -e "$src" ] || continue
    name=$(basename "${src%.typ}")
    out="$dir/thumbnail/$name.png"
    if [ ! -e "$work/$name.crop" ]; then
      typst compile --root "$dir" --package-cache-path "$cache" --ppi 300 "$src" "$out"
      continue
    fi
    # Render all the pages, then stack the requested parts. The images get an explicit
    # height: with the default fit "cover", Typst would crop them around their centre.
    typst compile --root "$dir" --package-cache-path "$cache" --ppi 300 "$src" "$work/$name-{p}.png"
    {
      echo '#set page(width: 17cm, height: auto, margin: 0pt)'
      echo '#let crop(page, from, height) = block(clip: true, width: 17cm, height: height, move('
      echo "  dx: -2cm, dy: -from, image(\"$name-\" + str(page) + \".png\", width: 21cm, height: 29.7cm)))"
      tr ';' '\n' < "$work/$name.crop" | while read -r page from height; do
        [ -n "$page" ] && echo "#crop($page, $from, $height)"
      done
    } > "$work/$name-crop.typ"
    typst compile --root "$dir" --ppi 300 "$work/$name-crop.typ" "$out"
  done
fi

echo "Images of $package $version regenerated ($mode)."
