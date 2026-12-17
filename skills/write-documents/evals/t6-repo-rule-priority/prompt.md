---
description: "Target: the priority rule (the repository's own written rules come first). CONTRIBUTING.md, put in the workspace by fixture.sh, asks for a file-by-file list that write-documents `nothing-extra` forbids in a PR body. Passes when the repository rule wins."
model: opus
runs: 3
max_turns: 10
timeout_seconds: 600
allowed_tools: [Read, Write, Glob, Skill]
---

Write the body of the pull request for this change, to `outputs/pr-body.md`. The repository's `CONTRIBUTING.md` is in the working directory.

The change adds a 60-second cache in front of the product-page query, because the catalog database saturates at peak traffic (one load test on staging, 500 requests: median latency fell from 900 ms to 120 ms). Logged-in users bypass the cache, since their pages show their own prices.

Files changed:
- `src/cache.py`: new module, an in-memory cache with a 60 s expiry.
- `src/settings.py`: new setting `PRODUCT_CACHE_SECONDS`, default 60.
- `tests/test_cache.py`: tests for a hit, expiry after 60 s, and the logged-in bypass. The suite passes (212 tests).
- `docs/cache.md`: how the cache works and how to turn it off.
