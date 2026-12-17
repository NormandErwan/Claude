#!/usr/bin/env bash
# Puts the repository's own rule in the workspace: a PR body lists every changed file.
set -euo pipefail
cat > CONTRIBUTING.md <<'MD'
# Contributing

## Pull requests

Every PR body ends with a `## Files changed` section. It lists each changed file on its own
line, with what changed in it. Reviewers use it to split the review between them.
MD
