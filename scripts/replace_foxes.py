"""Replaces Firefox's fox and "Kit" mascot artwork with Boreal artwork.

Matches tracked image files by name, so new mascot images in future Firefox
releases are caught too. Small single-colour icons get the Boreal mark (it follows
the theme colour); illustrations get the aurora scene; bitmaps get the logo.

Usage: python replace_foxes.py <firefox-checkout> <ui/art dir> <logo.png>
"""
import re
import shutil
import subprocess
import sys
from pathlib import Path

NAME = re.compile(r"(fox|mascot|(^|[-_])kit[-_.])", re.IGNORECASE)
SKIP_DIR = re.compile(r"(^|/)(tests?|docs|branding)/|/test_|storybook", re.IGNORECASE)
ICON_HINT = re.compile(r"(/icons?/|avatar|sidebar/(firefox|foxy)\.svg|smiling-fox-icon|logos/)",
                       re.IGNORECASE)


def main(ff, art, logo_png):
    ff, art = Path(ff), Path(art)
    files = subprocess.run(
        ["git", "-C", str(ff), "ls-files", "browser", "toolkit"],
        capture_output=True, text=True, check=True).stdout.splitlines()
    counts = {"mark": 0, "illustration": 0, "bitmap": 0}
    for rel in files:
        name = rel.rsplit("/", 1)[-1]
        ext = name.rsplit(".", 1)[-1].lower()
        if ext not in ("svg", "png", "webp", "avif") or SKIP_DIR.search(rel):
            continue
        if not NAME.search(name):
            continue
        dest = ff / rel
        if ext == "svg":
            kind = "mark" if ICON_HINT.search(rel) else "illustration"
            shutil.copyfile(art / f"boreal-{kind}.svg", dest)
            counts[kind] += 1
        elif ext == "png":
            shutil.copyfile(logo_png, dest)
            counts["bitmap"] += 1
    print(f"[boreal] replaced {sum(counts.values())} images: {counts}")


if __name__ == "__main__":
    main(*sys.argv[1:4])
