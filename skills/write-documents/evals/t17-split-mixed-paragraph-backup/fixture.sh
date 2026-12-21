#!/usr/bin/env bash
# A README whose first paragraph mixes two subjects, no CLAUDE.md.
# Written for t17: t16's structure in another domain (a backup tool).
set -euo pipefail
cat > README.md <<'MD'
# Stash

> Nightly backups of a project folder to any S3-compatible storage.

## Upload only what you need

Restores use daily snapshots, kept 30 days, and monthly archives, kept one year. Cache and build
folders are never restored, but the agent uploads every file of the watched folder by default. To
upload only the folders you list, add to `stash.yml`:

```yml
upload:
  mode: include-only
  include: [src, docs]
```

Folders outside `include` are then never backed up, so list every folder you may need to restore. A
`.stashignore` file in a listed folder still excludes the paths it names. If you run `stash` with
`--path`, that path is uploaded whatever `include` says.

## Restore a file

Run `stash restore <path>` to get the latest copy of a file, or `stash restore <path> --date
2026-03-01` for the snapshot of that day. Restored files never overwrite a newer local file unless you
add `--force`.

MD
