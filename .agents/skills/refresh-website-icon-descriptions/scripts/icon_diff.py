#!/usr/bin/env python3
"""Compare the icon descriptions file with the icons in exercism/website-icons.

usage: icon_diff.py DESCRIPTIONS.md [--download DIR]

Without --download, only file names are fetched.
--download saves the undocumented icons into DIR, which must be new or empty,
and renders each to PNG.
Needs an authenticated `gh`.
"""

import argparse
import json
import pathlib
import re
import shutil
import subprocess
import sys

ICONS = "repos/exercism/website-icons/contents/exercises"
SPEC = "repos/exercism/problem-specifications/contents/exercises"


def gh(path, raw=False):
    accept = ["-H", "Accept: application/vnd.github.raw+json"] if raw else []
    return subprocess.run(
        ["gh", "api", path, *accept], check=True, capture_output=True
    ).stdout


def listing(path):
    entries = json.loads(gh(path))
    # The contents API silently stops at 1000 entries.
    if len(entries) >= 1000:
        sys.exit(f"{path}: listing may be truncated, switch to the git trees API")
    return entries


def enlarge(svg):
    """Scale the root element to 512px; qlmanage draws small icons in a corner."""
    data = svg.read_bytes()
    root = re.search(rb"<svg\b[^>]*>", data)
    if not root or b"viewBox" not in root[0]:
        return
    tag = re.sub(rb'\s(width|height)="[^"]*"', b"", root[0])
    tag = tag.replace(b"<svg", b'<svg width="512" height="512"', 1)
    svg.write_bytes(data[: root.start()] + tag + data[root.end() :])


def render(svg):
    enlarge(svg)
    png = svg.with_name(svg.name + ".png")
    if shutil.which("rsvg-convert"):
        command = ["rsvg-convert", "-w", "512", "-o", str(png), str(svg)]
    elif shutil.which("qlmanage"):  # macOS; writes <name>.svg.png
        command = ["qlmanage", "-t", "-s", "512", "-o", str(svg.parent), str(svg)]
    else:
        return None
    subprocess.run(command, capture_output=True)
    return png if png.exists() else None


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("descriptions", type=pathlib.Path)
    parser.add_argument("--download", type=pathlib.Path, metavar="DIR")
    args = parser.parse_args()

    text = args.descriptions.read_text(encoding="utf-8")
    rows = re.findall(r"^\| `([^`]+)`", text, re.M)

    icons = {
        e["name"].removesuffix(".svg"): e["size"]
        for e in listing(ICONS)
        if e["name"].endswith(".svg")
    }
    spec = {e["name"] for e in listing(SPEC) if e["type"] == "dir"}
    wanted = set(icons) - spec
    new = sorted(wanted - set(rows))
    stale = sorted(set(rows) - wanted)
    duplicated = sorted({r for r in rows if rows.count(r) > 1})

    print(f"icons: {len(icons)}")
    print(f"excluded (named like a problem-specifications exercise): {len(set(icons) & spec)}")
    print(f"to be described: {len(wanted)}")
    print(f"rows in the file: {len(rows)}")
    for title, names in (("new", new), ("stale", stale), ("duplicated", duplicated)):
        print(f"\n{title}: {len(names)}")
        for name in names:
            size = f" ({icons[name]} bytes)" if name in icons else ""
            print(f"- {name}{size}")

    if args.download and new:
        args.download.mkdir(parents=True, exist_ok=True)
        if any(args.download.iterdir()):
            sys.exit(f"{args.download} is not empty")
        print()
        for name in new:
            if not re.fullmatch(r"[a-z0-9-]+", name):
                print(f"skipped unexpected name: {name!r}")
                continue
            svg = args.download / f"{name}.svg"
            svg.write_bytes(gh(f"{ICONS}/{name}.svg", raw=True))
            png = render(svg)
            print(png or f"{svg} (not rendered)")


if __name__ == "__main__":
    main()
