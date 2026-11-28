---
description: "Target criteria: dated-names and outside-reviewer (spec rules `dated-names`, `outside-reviewer`), the two rules the other cases cannot show: their prompts fix the file name, and no grader reads the trace. No CLAUDE.md in either arm, so the skill alone must carry both rules."
model: opus
runs: 3
max_turns: 16
timeout_seconds: 900
allowed_tools: [Read, Write, Skill, Agent]
---

Write up the research below as a Markdown report in `docs/research/`, for the platform team, who will decide next sprint whether to move our CI caches to a shared bucket. Pick the file name yourself.

Question: would a shared S3 bucket for CI build caches be faster than the per-runner local disk cache we use today?

What I measured, last week, on the `api` repository, 40 builds per setup:
- Local disk cache (today): median build 6 min 10 s; cold builds (new runner, empty cache) 14 min 30 s, which is 22% of builds because runners are recycled every 6 hours.
- Shared S3 bucket, same region: median build 6 min 50 s (cache download adds about 40 s); cold builds disappear, since every runner reads the same bucket.
- Mean build time over the 40 builds: local 8 min 00 s, S3 6 min 55 s.
- S3 cost: about $35 per month at our volume (storage plus requests), from the AWS pricing calculator.

Caveats:
- One repository only. The `web` repository has caches four times larger, which I did not test.
- The week measured had no runner-image update; an image update invalidates both caches.
