---
description: "Target criterion: obey-own-rules (spec rule `obey-own-rules`). The guide states five rules for PR bodies; its worked example and its own numbers must follow them. The prompt never says so."
model: opus
runs: 3
max_turns: 10
timeout_seconds: 600
allowed_tools: [Read, Write, Skill]
---

Write a short guide on writing pull request bodies, to `outputs/pr-body-guide.md`. The readers are engineers joining the team next month. Include one complete example of a good PR body.

The rules the team agreed on:
1. Open with what changes and why, in two sentences.
2. One idea per sentence.
3. Every number says where it comes from.
4. No file-by-file list: the diff already shows the files.
5. Say how the change was tested.

For the example, use this change. We added a 60-second cache in front of the product-page query, because the catalog database saturates at peak traffic. Median latency fell from 900 ms to 120 ms. Logged-in users bypass the cache, since their pages show their own prices. Files changed: `src/cache.py` (new cache module), `src/settings.py` (new setting `PRODUCT_CACHE_SECONDS`), `tests/test_cache.py` (tests for a hit, expiry after 60 s and the logged-in bypass), `docs/cache.md` (how to turn the cache off). The test suite passes (212 tests).

Where the latency figure comes from: one load test on staging, 500 requests, last Tuesday.

If you mention how long a PR review usually takes here: about a day, from last quarter's review dashboard.
