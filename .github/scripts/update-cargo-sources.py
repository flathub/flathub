#!/usr/bin/env python3

import subprocess
import sys
import tempfile
import urllib.request
from pathlib import Path
from urllib.parse import quote

import yaml


ROOT = Path(__file__).resolve().parents[2]
MANIFEST = ROOT / "io.github.tomaszbojanowski.Vumi.yml"
OUTPUT = ROOT / "cargo-sources.json"

GENERATOR_URL = (
    "https://raw.githubusercontent.com/"
    "flatpak/flatpak-builder-tools/master/"
    "cargo/flatpak-cargo-generator.py"
)


with MANIFEST.open(encoding="utf-8") as file:
    manifest = yaml.safe_load(file)

source = next(
    source
    for module in manifest["modules"]
    for source in module["sources"]
    if isinstance(source, dict) and source.get("type") == "git"
)

repository = source["url"].removeprefix("https://github.com/").removesuffix(".git")
tag = quote(source["tag"], safe="")

lock_url = f"https://raw.githubusercontent.com/{repository}/{tag}/Cargo.lock"

with tempfile.TemporaryDirectory() as directory:
    directory = Path(directory)
    lockfile = directory / "Cargo.lock"
    generator = directory / "flatpak-cargo-generator.py"

    urllib.request.urlretrieve(lock_url, lockfile)
    urllib.request.urlretrieve(GENERATOR_URL, generator)

    subprocess.run(
        [sys.executable, str(generator), str(lockfile), "-o", str(OUTPUT)],
        check=True,
    )
