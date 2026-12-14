"""Rename files exported by `xcresulttool export attachments` to their readable names."""
import json
import sys
from pathlib import Path


def rename_attachments(folder: Path) -> None:
    manifest = json.loads((folder / "manifest.json").read_text())
    for test in manifest:
        for attachment in test.get("attachments", []):
            exported = folder / attachment["exportedFileName"]
            readable_name = attachment.get("suggestedHumanReadableName")
            if readable_name and exported.exists():
                exported.rename(folder / readable_name)


def main() -> None:
    rename_attachments(Path(sys.argv[1]))


if __name__ == "__main__":
    main()
