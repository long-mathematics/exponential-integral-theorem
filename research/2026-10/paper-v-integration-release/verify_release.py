"""Verify the original Paper V release and its archived evidence in place."""
import hashlib
import json
from pathlib import Path
from zipfile import ZipFile


def main():
    archive = Path(__file__).with_name("paper-v-checked-integration-2026-10-06.zip")
    if hashlib.sha256(archive.read_bytes()).hexdigest() != "677fa9b8e69782df2a0fba3678fc44d5f6a45fa56a5f61df5d0aab1aabb833bb":
        raise ValueError("Original release SHA-256 mismatch")
    prefix = "paper-v-integration-2026-10-06/"
    with ZipFile(archive) as release:
        manifest = json.loads(release.read(prefix + "FINAL-VERIFICATION.json"))
        for name, expected in manifest["files"].items():
            if hashlib.sha256(release.read(prefix + name)).hexdigest() != expected:
                raise ValueError(f"Manifest mismatch for {name}")
    print(f"Distribution and {len(manifest['files'])} original manifest entries match")


if __name__ == "__main__":
    main()
