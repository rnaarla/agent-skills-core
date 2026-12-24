# Agent Skills Core

A curated, end to end systems engineering skill set for AI coding agents:
49 core skills installed globally for VS Code, Cursor, and Antigravity, plus
421 archived skills organized by source collection for per-project use.

The core set covers the full lifecycle: spec and architecture, planning and
build, testing, data, cloud platform, CI/CD, deployment, observability,
chaos engineering, security scanning, Prisma Cloud Compute, and regulatory
audit evidence. It was pruned from 465 skills across 12 collections, keeping
one primary skill per capability, and five skills were written to fill gaps
none of the collections covered: `cloud-platform-engineering`,
`chaos-engineering`, `application-security-scanning`, `prisma-compute`, and
`regulatory-audit-evidence`.

## Quick install

Requirements: macOS or Linux, bash, and at least one of VS Code, Cursor, or
Antigravity. No other dependencies. The setup script uses only `bash`,
`find`, `cp`, `mv`, `mkdir`, and `date`, which ship with macOS and every
Linux distribution.

```bash
git clone https://github.com/rnaarla/agent-skills-core.git
cd agent-skills-core
./setup.sh --dry-run   # preview: shows exactly what will change
./setup.sh             # install
./verify.sh            # confirm counts in every location
```

Then restart VS Code, Cursor, and Antigravity, or reload their windows, so
they rescan the skill folders. That restart is required; editors do not
reliably pick up new personal skills in a running window.

If you received this project as a folder or zip instead of a git clone, the
steps are identical: open a terminal in the project root, the folder that
contains `setup.sh`, `skills/`, and `archive/`, and run the three commands
above. If `./setup.sh` reports "permission denied", the executable bit was
lost in transit; run `chmod +x setup.sh verify.sh` once and retry.

## What setup.sh does, step by step

1. Locates the project root from the script's own path, so it works from any
   current directory: `./setup.sh`, `~/code/agent-skills-core/setup.sh`, and
   `bash setup.sh` all behave the same.
2. Counts the core skills in `skills/` (folders containing a `SKILL.md`) and
   stops with an error if none are found, so a broken or partial copy fails
   loudly instead of installing nothing.
3. For each of the four install locations, in order:
   - VS Code personal skills: `~/.copilot/skills`
   - Cursor personal skills: `~/.cursor/skills`
   - Antigravity global skills: `~/.gemini/config/skills`
   - Shared cross-tool skills: `~/.agents/skills`
4. Creates the parent directory if it does not exist, so a fresh machine
   with no prior skill folders installs cleanly.
5. In the shared location only, preserves a pre-existing
   `microsoft-foundry` skill by moving it aside before replacement and
   restoring it afterward.
6. Backs up any existing skill folder by renaming it with a timestamp, for
   example `~/.copilot/skills.backup-20261224-155500`. Nothing is deleted.
   To undo the install, delete the new `skills` folder and rename the backup
   back to `skills`.
7. Copies the 49 core skill folders and `CORE-MANIFEST.json` into the
   location.
8. Counts the installed top-level skills and prints the result per location.
9. Prints the restart reminder and where the archive lives.

The script is idempotent. Running it again backs up the current install and
reinstalls the same 49 skills, ending in the same state. Running it with
`--dry-run` prints every action it would take and changes nothing.

## Verify the install

```bash
./verify.sh
```

Expected output on a clean install:

```text
Expected core skills: 49
VS Code: 49 top-level skills at /Users/you/.copilot/skills
Cursor: 49 top-level skills at /Users/you/.cursor/skills
Antigravity: 49 top-level skills at /Users/you/.gemini/config/skills
Shared: 49 top-level skills at /Users/you/.agents/skills
Verification passed.
```

If the shared location contains a preserved `microsoft-foundry` skill, its
line reports 50 and notes the preservation; verification still passes.
`verify.sh` also checks that every core skill's frontmatter `name` matches
its folder name, which is what editors require for discovery.

Manual spot check, any one location:

```bash
ls ~/.copilot/skills | wc -l        # 50: 49 skills + CORE-MANIFEST.json
ls ~/.copilot/skills/prisma-compute # SKILL.md
```

## Using the skills

After restarting the editor, skills are discovered automatically from the
personal skill folders and matched by their descriptions, or invoked
explicitly by name depending on the tool. The full core list with
descriptions is in [CORE-SKILLS.md](CORE-SKILLS.md).

The core set by lifecycle stage:

- Spec and architecture: `brainstorming`, `spec-driven-development`,
  `domain-modeling`, `documentation-and-adrs`, `api-and-interface-design`,
  `hexagonal-architecture`, `improve-codebase-architecture`,
  `doubt-driven-development`
- Planning and build: `writing-plans`, `incremental-implementation`,
  `test-driven-development`, `systematic-debugging`,
  `code-review-and-quality`, `git-workflow-and-versioning`,
  `using-git-worktrees`, `source-driven-development`,
  `context-engineering`, `verification-loop`
- Data and application platform: `database-migrations`, `postgres-patterns`,
  `redis-patterns`, `backend-patterns`, `frontend-ui-engineering`,
  `e2e-testing`
- Cloud, CI/CD, and deployment: `cloud-platform-engineering`,
  `docker-patterns`, `kubernetes-patterns`, `terraform-patterns`,
  `deployment-patterns`, `ci-cd-and-automation`, `shipping-and-launch`
- Post-deploy operations: `observability-and-instrumentation`,
  `performance-optimization`, `production-audit`, `error-handling`,
  `change-impact`, `chaos-engineering`
- Security and compliance: `security-and-hardening`,
  `application-security-scanning`, `prisma-compute`,
  `web-perimeter-owasp-2025-audit`, `agent-security-hardening`,
  `healthcare-phi-compliance`, `hipaa-compliance`,
  `regulatory-audit-evidence`
- Agent engineering: `using-superpowers`, `writing-skills`,
  `agent-architecture-audit`, `eval-harness`

## The archive: 421 skills, per project

`archive/` holds the remaining skills from the 12 source collections,
organized by collection, outside every editor discovery path. They are not
loaded, not matched, and cost nothing until you choose one. To use an
archived skill in a project, copy its folder into that project's skill
directory and restart the editor:

```bash
# Example: add the Go patterns skill to one project only
mkdir -p /path/to/project/.agents/skills
cp -R archive/03-ecc/golang-patterns /path/to/project/.agents/skills/
```

Project skill directories by tool: `.agents/skills` (shared), `.cursor/skills`
(Cursor), `.github/skills` (VS Code). To promote an archived skill to a
global install instead, copy it into any of the four personal locations
listed above. See [archive/README.md](archive/README.md) for the pack list.

## Updating

```bash
cd agent-skills-core
git pull
./setup.sh
./verify.sh
```

Each run backs up the previous install with a timestamp. Old backups are
ordinary folders next to the install locations, for example
`~/.copilot/skills.backup-20261224-155500`; delete them when you no longer
want the rollback path. They are never scanned by editors because only the
exact `skills` folder is a discovery path.

## Uninstall

```bash
rm -rf ~/.copilot/skills ~/.cursor/skills ~/.gemini/config/skills ~/.agents/skills
```

Then, if a timestamped backup exists and you want the previous state back,
rename it: `mv ~/.copilot/skills.backup-<timestamp> ~/.copilot/skills`, and
likewise for the other locations. Restart the editors afterward.

## Troubleshooting

- "permission denied" running `./setup.sh`: run `chmod +x setup.sh verify.sh`
  once. This happens when the project arrived as a zip that dropped
  executable bits.
- "no skills found": you are not in a complete copy of the project. The
  project root must contain `skills/` with 49 skill folders. Re-clone or
  re-copy the full project.
- Editor does not show the skills: restart the editor or reload its window.
  Confirm the folders exist with `./verify.sh`. In VS Code, personal skills
  live in `~/.copilot/skills`; if your VS Code version expects a different
  location, copy the same folders there, the format is identical.
- A skill fires when it should not, or two skills overlap: that is a curation
  signal, not an install failure. Remove the weaker skill's folder from the
  personal locations, or narrow its description. The archive exists so
  removal is reversible.
- Windows: run the script under Git Bash or WSL. The install locations are
  the same relative paths under your user profile. Native PowerShell is not
  supported by this script.

## Project layout

```text
agent-skills-core/
  README.md           this file
  CORE-SKILLS.md      the 49 core skills with descriptions
  NOTICE.md           source collections and attribution
  setup.sh            end to end installer, idempotent, with backups
  verify.sh           install verification
  skills/             49 core skills + CORE-MANIFEST.json
  archive/            421 archived skills in 12 collection packs
```

## Curation principle

A skill earns a global install by repeatedly producing accepted work
without false matches. Everything else is inventory, and inventory has a
carrying cost: longer discovery lists, noisier matching, and unpredictable
overlap when three skills claim the same task. Core is what the lifecycle
needs every week. The archive is what a specific project might need once.
