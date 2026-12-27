# Jasper · One Dark Pro

This fork adds a One Dark Pro palette to [Jasper](https://github.com/vinceliuice/Jasper-gtk-theme). The dark colors follow [Adwaita One Dark](https://github.com/lonr/adwaita-one-dark). The light variant uses a complementary palette.

[Guia em português](docs/ONE-DARK.md) · [Releases](https://github.com/lucasplaster/Jasper-gtk-theme/releases)

## Install One Dark Pro

Run one of these commands from the repository root with Bash and sassc installed.

```bash
# Dark only
./install.sh -c dark --tweaks onedark

# Standard, light and dark
./install.sh --tweaks onedark
```

Select **Jasper-Dark-OneDark** in GNOME Tweaks. Enable the User Themes extension for the Shell. The optional `-l` flag changes the user's GTK 4 configuration links. Back up any custom configuration first.

## Build and distribute

Run `./build.sh --tweaks onedark` to build CSS or `./release/onedark.sh` to test and package all three variants. The package script requires Python 3, GNU tar and xz. It writes `release/Jasper-OneDark.tar.xz`. A push of an `onedark-v*` tag triggers a GitHub release. Manual runs only build the artifact.

Both scripts append [the Nautilus path bar fix](src/sass/gtk/nautilus-pathbar.css) once at the end of each GTK 3 and 4 stylesheet. Change the [SCSS palette](src/sass/_color-palette-onedark.scss) to customize the colors. Regenerate the included GTK control PNGs with `./tools/render-onedark.sh` and Inkscape 1.4 when needed.

## Original Jasper preview

![Jasper](preview.png?raw=true)

## Support the original Jasper author

Donations go to the original author, vinceliuice.

<span class="paypal"><a href="https://www.paypal.me/vinceliuice" title="Donate to this project using Paypal"><img src="https://www.paypalobjects.com/webstatic/mktg/Logo/pp-logo-100px.png" alt="PayPal donate button" /></a></span>

## Requirements

- GTK `>=3.20`
- `gnome-themes-extra` (or `gnome-themes-standard`)
- Murrine engine — The package name depends on the distro.
  - `gtk-engine-murrine` on Arch Linux
  - `gtk-murrine-engine` on Fedora
  - `gtk2-engine-murrine` on openSUSE
  - `gtk2-engines-murrine` on Debian, Ubuntu, etc.
- `sassc` — build dependency

- `Icon theme` [Colloid teal icon theme](https://github.com/vinceliuice/Colloid-icon-theme)

- `Wallpaper` [Vimix wallpapers](https://github.com/vinceliuice/vimix-kde/tree/master/wallpaper)

## Installation

### Manual Installation

Run the following commands in the terminal:

```sh
./install.sh
```

> Tip: `./install.sh` allows the following options:

```
-d, --dest DIR          Specify destination directory (Default: $HOME/.themes)

-n, --name NAME         Specify theme name (Default: Jasper)

-t, --theme VARIANT     Specify theme color variant(s) [default|purple|pink|red|orange|yellow|green|blue|grey|all] (Default: teal)

-c, --color VARIANT     Specify color variant(s) [standard|light|dark] (Default: All variants)

-s, --size VARIANT      Specify size variant [standard|compact] (Default: standard variant)

-l, --libadwaita        Link installed gtk-4.0 theme to config folder for all libadwaita app use this theme

-r, --remove,
-u, --uninstall         Uninstall/Remove installed themes

--tweaks                Specify versions for tweaks [onedark|nord|dracula|black|macos] (choose one palette)
                        1. onedark, nord or dracula for the color palette
                        2. black:        Blackness color version
                        3. macos:        Macos style windows button

-h, --help              Show help
```

> For more information, run: `./install.sh --help`

### Flatpak Installation

Automatically install your host GTK+ theme as a Flatpak. Use this:

- [stylepak](https://github.com/refi64/stylepak)

