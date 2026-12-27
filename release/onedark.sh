#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
export HOME="$stage/home"
mkdir -p "$HOME" "$stage/themes"
unset XDG_DATA_HOME DESKTOP_SESSION COLOR_VARIANTS
./build.sh --tweaks onedark
./install.sh -d "$stage/themes" --tweaks onedark
python3 tools/check-onedark.py "$stage/themes" --build
cp LICENSE docs/ONE-DARK.md "$stage/themes/"
# Include all three variants with their Xfwm HiDPI companions.
tar -C "$stage/themes" -cJf release/Jasper-OneDark.tar.xz .
xz -t release/Jasper-OneDark.tar.xz
