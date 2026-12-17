#!/usr/bin/env bash
# A small CLI and its README: the task changes the code, then the README.
set -euo pipefail
cat > tidy.py <<'PY'
"""tidy: move files from a folder into subfolders named after their extension."""
import argparse
import shutil
from pathlib import Path


def main():
    parser = argparse.ArgumentParser(description="Sort files into folders by extension.")
    parser.add_argument("folder", type=Path)
    args = parser.parse_args()
    for path in sorted(args.folder.iterdir()):
        if not path.is_file():
            continue
        target = args.folder / (path.suffix.lstrip(".") or "no-extension")
        target.mkdir(exist_ok=True)
        shutil.move(str(path), target / path.name)
        print(f"{path.name} -> {target.name}/")


if __name__ == "__main__":
    main()
PY
cat > README.md <<'MD'
# tidy

Sorts the files of a folder into subfolders named after their extension.

## Usage

```bash
python tidy.py ~/Downloads
```

Each moved file is printed as `<name> -> <subfolder>/`. Files without an extension go to `no-extension/`.
MD
