"""Validate a staged Jasper install before distributing it."""
from pathlib import Path
import re
import sys

root = Path(sys.argv[1])
suffix = (Path(__file__).resolve().parents[1] / "src/sass/gtk/nautilus-pathbar.css").read_bytes()


def require(condition, path, message):
    if not condition:
        raise SystemExit(f"{path}: {message}")


def check_gtk(path, dark):
    content = path.read_bytes()
    require(content.endswith(suffix) and content.count(suffix) == 1, path, "invalid Nautilus footer")
    background = b"#282c34" if dark else b"#e9edf4"
    require(b"@define-color theme_bg_color " + background + b";" in content, path, "unexpected window color")
    require(b"gtkmix(" not in content and b"Opacity(var(" not in content, path, "invalid GTK expression")


for variant in ("", "-Light", "-Dark"):
    theme = root / f"Jasper{variant}-OneDark"
    for version in ("3.0", "4.0"):
        folder = theme / f"gtk-{version}"
        check_gtk(folder / "gtk.css", variant == "-Dark")
        check_gtk(folder / "gtk-dark.css", True)
        if "--build" in sys.argv:
            check_gtk(Path(f"src/main/gtk-{version}/gtk{variant}.css"), variant == "-Dark")
    for relative in ("gtk-2.0/gtkrc", "gnome-shell/gnome-shell.css", "cinnamon/cinnamon.css"):
        file = theme / relative
        require(("#4d78cc" if variant == "-Dark" else "#4067b2") in file.read_text(), file, "missing accent")
    for path in theme.rglob("*.css"):
        for url in re.findall(r"""url\(["']?([^"')]+)""", path.read_text()):
            if not url.startswith("resource:"):
                require((path.parent / url).is_file(), path, f"missing {url}")
    for path in theme.rglob("*"):
        if path.is_symlink():
            require(path.exists(), path, "broken link")
print("Verified standard, light and dark themes, GTK footers and local resources.")
