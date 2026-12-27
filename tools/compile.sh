# Shared by build.sh and install.sh. Keep the literal CSS out of Sass:
# its number and color normalization changes the required final block.
compile_gtk() {
  local input=$1 output=$2
  sassc -M -t expanded "$input" "$output" || return 1
  printf '\n' >> "$output"
  cat "$SRC_DIR/sass/gtk/nautilus-pathbar.css" >> "$output"
}

onedark_color() {
  sed -i 's/color-palette-default/color-palette-onedark/; /\$colorscheme:/s/default/onedark/' "$SRC_DIR/sass/_tweaks-temp.scss"
}
