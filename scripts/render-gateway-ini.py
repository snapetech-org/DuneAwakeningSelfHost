#!/usr/bin/env python3
"""Render gateway.ini identity from the selected deployment environment."""

import argparse
import os
import pathlib
import re
import tempfile


ROOT = pathlib.Path(__file__).resolve().parents[1]


def read_env(path):
    values = {}
    for line in pathlib.Path(path).read_text(encoding="utf-8").splitlines():
        key, separator, value = line.partition("=")
        if separator and re.fullmatch(r"[A-Z][A-Z0-9_]*", key):
            value = value.strip()
            if len(value) >= 2 and value[0] == value[-1] and value[0] in "\"'":
                value = value[1:-1]
            values[key] = value
    return values


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("env_file", nargs="?", default=".env")
    parser.add_argument("--output", default=str(ROOT / "config/gateway.ini"))
    args = parser.parse_args()
    env_path = pathlib.Path(args.env_file)
    if not env_path.is_absolute():
        env_path = ROOT / env_path
    values = read_env(env_path.resolve())
    server_name = values.get("WORLD_UNIQUE_NAME", "").strip()
    display_name = (values.get("DUNE_SERVER_DISPLAY_NAME") or values.get("WORLD_NAME") or "").strip()
    if not server_name or not display_name or any("\n" in value or "\r" in value for value in (server_name, display_name)):
        parser.error("WORLD_UNIQUE_NAME and DUNE_SERVER_DISPLAY_NAME (or WORLD_NAME) are required")

    output = pathlib.Path(args.output)
    if not output.is_absolute():
        output = ROOT / output
    content = output.read_text(encoding="utf-8")
    content, server_count = re.subn(r"(?m)^([ \t]*ServerName[ \t]*=).*?$", lambda match: match.group(1) + server_name, content)
    content, display_count = re.subn(r"(?m)^([ \t]*display_name[ \t]*=).*?$", lambda match: match.group(1) + display_name, content)
    if server_count != 1 or display_count != 1:
        raise SystemExit("gateway.ini must contain exactly one ServerName and one display_name field")
    if "@WORLD_UNIQUE_NAME@" in content or "@DUNE_SERVER_DISPLAY_NAME@" in content:
        raise SystemExit("gateway.ini identity placeholders were not rendered")
    descriptor, temporary = tempfile.mkstemp(prefix=".gateway.ini.", dir=output.parent)
    try:
        with os.fdopen(descriptor, "w", encoding="utf-8") as handle:
            handle.write(content)
            handle.flush()
            os.fsync(handle.fileno())
        os.chmod(temporary, output.stat().st_mode & 0o777)
        os.replace(temporary, output)
    finally:
        pathlib.Path(temporary).unlink(missing_ok=True)


if __name__ == "__main__":
    main()
