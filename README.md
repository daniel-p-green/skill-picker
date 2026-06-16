# skill-picker

`skill-picker` is a Codex skill that helps an agent choose and combine installed skills before starting a task.

It is for people who have many skills installed but are not confident the right ones are being used consistently.

## What It Does

`skill-picker` turns a user request into a recommended skill stack:

- names the lead skill that should shape the work
- suggests supporting skills with clear roles
- adapts the number of skills to the task
- explains the execution order
- calls out weak fits instead of padding the list

It is not an automatic dispatcher. It does not silently run every recommended skill, and it does not claim a skill exists unless that skill is visible in the current thread or verified on disk.

## Install

Clone this repo, then run the installer:

```bash
git clone https://github.com/daniel-p-green/skill-picker.git
cd skill-picker
./scripts/install-skill.sh
```

The installer symlinks the skill into:

```bash
${CODEX_HOME:-$HOME/.codex}/skills/skill-picker
```

Restart or refresh Codex after installing so `$skill-picker` appears in the skill inventory.

Manual install:

```bash
mkdir -p "${CODEX_HOME:-$HOME/.codex}/skills"
ln -s "$PWD/skill/skill-picker" "${CODEX_HOME:-$HOME/.codex}/skills/skill-picker"
```

## Use

Ask Codex:

```text
Use $skill-picker to choose the best skills for this task before you start.
```

Or:

```text
Which installed skills should we use for this?
```

Expected output:

```text
Recommended stack:

Lead:
1. frontend-design - role: shapes the interface quality bar.

Supporting:
2. accessibility - role: checks usability and inclusive interaction.
3. playwright - role: verifies the local browser surface.
4. polish - role: tightens public copy after the feature works.

Execution order:
1. Start with frontend-design.
2. Implement and verify with playwright.
3. Finish with accessibility and polish passes.
```

## Stack Size

The skill uses 4-6 recommendations as the normal default for non-trivial work, but it adjusts:

- 1-2 skills for tiny or direct tasks
- 3-4 skills for focused single-artifact work
- 4-6 skills for ambiguous, public, or quality-sensitive work
- 6-8 skills for complex cross-domain work where each skill has a distinct role

The count is a quality tool, not a quota.

## Verify

Run:

```bash
./scripts/check.sh
```

This checks the repo structure, skill metadata, public-file hygiene, and shell scripts.

## Repo Layout

```text
.
├── skill/skill-picker/          # installable skill payload
│   ├── SKILL.md
│   └── agents/openai.yaml
├── scripts/install-skill.sh     # local installer
├── scripts/check.sh             # package validation
├── AGENTS.md
├── LICENSE
└── README.md
```

## Scope

Good fit:

- choosing among many installed skills
- comparing skill options before implementation
- building a multi-skill execution stack
- making skill use more visible and deliberate

Not a good fit:

- discovering new external skills by itself
- replacing task-specific skill instructions
- guaranteeing that newly installed skills are visible in the current thread
- automatically executing a full task when the user only asked for routing

## License

MIT. See [`LICENSE`](LICENSE).
