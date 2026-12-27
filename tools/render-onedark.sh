#!/usr/bin/env bash
# Maintainers only. End users install the committed PNGs.
set -euo pipefail
cd "$(dirname "$0")/../src/assets"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
palette=../sass/_color-palette-onedark.scss
color() {
  local value
  value=$(awk -v key="\$$1:" '$1==key {print substr($2,1,7)}' "$palette")
  [[ $value =~ ^#[0-9a-fA-F]{6}$ ]] || exit 1
  echo "$value"
}
dark=$(color blue-light)
light=$(color blue-dark)
for section in gtk gtk-2.0 gtk-2.0-dark; do
  case $section in
    gtk) src=gtk/assets; list=gtk/assets.txt ;;
    gtk-2.0) src=gtk-2.0/assets; list=gtk-2.0/assets-theme.txt ;;
    gtk-2.0-dark) src=gtk-2.0/assets-Dark; list=gtk-2.0/assets-theme.txt ;;
  esac
  dir="$src-OneDark"
  mkdir -p "$dir"
  sed -e "s/#4DB6AC/$dark/g; s/#009688/$light/g; s/#3C3C3C/$(color grey-650)/g; s/#212121/$(color grey-800)/g" \
      -e 's/stop-color="#000000"/stop-color="#f9f9ff"/g; s/stop-opacity=".87"/stop-opacity="1"/g' \
      "$src.svg" > "$tmp/theme.svg"
  actions=
  while read -r id || [[ -n $id ]]; do
    [[ -n $id ]] || continue
    actions+="export-id:$id;export-id-only;export-dpi:96;export-filename:$dir/$id.png;export-do;"
    if [[ $section == gtk ]]; then
      actions+="export-dpi:192;export-filename:$dir/$id@2.png;export-do;"
    fi
  done < "$list"
  inkscape "$tmp/theme.svg" --actions="$actions"
done
