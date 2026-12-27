#! /usr/bin/env bash

set -eo pipefail
cd "$(dirname "$0")"
SRC_DIR="$PWD/src"
source tools/compile.sh
case "$*" in
  "") ;;
  "--tweaks onedark") scheme=onedark ;;
  *) echo "Usage: ./build.sh [--tweaks onedark]" >&2; exit 2 ;;
esac

# Check command availability
function has_command() {
  command -v $1 > /dev/null
}

if [ ! "$(which sassc 2> /dev/null)" ]; then
  echo sassc needs to be installed to generate the css.
  if has_command zypper; then
    sudo zypper in sassc
  elif has_command apt; then
    sudo apt install sassc
  elif has_command dnf; then
    sudo dnf install -y sassc
  elif has_command yum; then
    sudo yum install sassc
  elif has_command pacman; then
    sudo pacman -S --noconfirm sassc
  fi
fi

SASSC_OPT="-M -t expanded"

_COLOR_VARIANTS=('' '-Light' '-Dark')
if [ ! -z "${COLOR_VARIANTS:-}" ]; then
  IFS=', ' read -r -a _COLOR_VARIANTS <<< "${COLOR_VARIANTS:-}"
fi

cp -rf src/sass/_tweaks.scss src/sass/_tweaks-temp.scss
cp -rf src/sass/gnome-shell/_common.scss src/sass/gnome-shell/_common-temp.scss

if [[ ${scheme:-} == onedark ]]; then
  onedark_color
  sed -i 's/widgets-40-0/widgets-48-0/;s/extensions-40-0/extensions-46-0/' src/sass/gnome-shell/_common-temp.scss
fi

for color in "${_COLOR_VARIANTS[@]}"; do
  compile_gtk "src/main/gtk-3.0/gtk${color}.scss" "src/main/gtk-3.0/gtk${color}.css"
  echo "==> Generating the 3.0 gtk${color}.css..."
  compile_gtk "src/main/gtk-4.0/gtk${color}.scss" "src/main/gtk-4.0/gtk${color}.css"
  echo "==> Generating the 4.0 gtk${color}.css..."
  sassc $SASSC_OPT src/main/gnome-shell/gnome-shell${color}.{scss,css}
  echo "==> Generating the gnome-shell${color}.css..."
  sassc $SASSC_OPT src/main/cinnamon/cinnamon${color}.{scss,css}
  echo "==> Generating the cinnamon${color}.css..."
done
