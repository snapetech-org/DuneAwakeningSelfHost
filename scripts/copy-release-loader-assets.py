#!/usr/bin/env python3
"""Copy only the exact-version loader assets into a release directory."""

import argparse
import pathlib
import re
import shutil
import sys


ASSETS = {
    "linux-server-loader": ("dune-linux-server-loader", "linux-x86_64"),
    "linux-client-loader": ("dune-linux-client-loader", "linux-x86_64"),
    "windows-client-loader": ("dune-windows-client-loader", "windows-x86_64"),
}
SUFFIXES = (".tar.gz", ".tar.gz.sha256", ".tar.gz.verification.json")


def copy_assets(root, version, output):
    if not re.fullmatch(r"v(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)(?:-[0-9A-Za-z.-]+)?", version):
        raise ValueError("version must be an exact SemVer tag")
    root = pathlib.Path(root)
    output = pathlib.Path(output)
    output.mkdir(parents=True, exist_ok=True)
    copied = []
    for directory, (prefix, platform) in ASSETS.items():
        base = f"{prefix}-{version}-{platform}"
        for suffix in SUFFIXES:
            source = root / directory / f"{base}{suffix}"
            if not source.is_file() or source.is_symlink():
                raise FileNotFoundError(f"required exact-version loader asset missing or unsafe: {source}")
            destination = output / source.name
            shutil.copy2(source, destination)
            copied.append(destination)
    return copied


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", required=True, type=pathlib.Path)
    parser.add_argument("--version", required=True)
    parser.add_argument("--output-dir", required=True, type=pathlib.Path)
    args = parser.parse_args(argv)
    try:
        copied = copy_assets(args.root, args.version, args.output_dir)
    except (OSError, ValueError) as exc:
        print(str(exc), file=sys.stderr)
        return 1
    print(f"copied {len(copied)} exact-version loader assets for {args.version}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
