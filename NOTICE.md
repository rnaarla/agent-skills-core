# Sources and Attribution

The 465 skills in this project were selected, deduplicated, and curated from
12 open agent skill collections downloaded on 2026-12-24:

1. Superpowers
2. Matt Pocock skills
3. ECC
4. Karpathy-inspired skills
5. Anthropic document skills
6. Ponytail
7. UI UX Pro Max
8. Graphify
9. Caveman
10. Addy Osmani agent skills
11. Understand Anything
12. Impeccable

Platform duplicates inside each repository were deduplicated to one canonical
copy per skill. Two name collisions were renamed so both skills survive:
Addy Osmani `test-driven-development` became `addy-test-driven-development`,
and UI UX Pro Max `design-system` became `ui-ux-design-system`. Graphify's
lowercase `skill.md` was normalized to `SKILL.md`.

Five core skills were written for this project to fill lifecycle gaps:
`cloud-platform-engineering`, `chaos-engineering`,
`application-security-scanning`, `prisma-compute`, and
`regulatory-audit-evidence`.

Each archived and core skill remains the work of its original authors under
its original license. Check the source collection before redistributing any
individual skill commercially.

Bundled font binaries (108 TTF files, duplicated across two skills) and a
showcase PDF were removed from this project. Skills reference system fonts
or download chosen families from Google Fonts instead. A skill carries
instructions, scripts, and data it needs to run, not asset libraries.
Test suites and fixtures were also removed; they serve skill development,
not skill execution. Runtime scripts and the data they read are kept.
