# AGENTS.md

These instructions apply to this repository.

- Keep the installable skill payload in `skill/skill-picker/`.
- Keep `SKILL.md` concise and focused on routing behavior. Do not add broad essays or unrelated skill-management advice.
- Preserve the inventory boundary: the skill routes from visible skill metadata unless the user explicitly asks to inspect files on disk.
- Keep public claims honest. Do not imply automatic execution, hidden skill discovery, or guaranteed routing after a new install without a refresh.
- Run `./scripts/check.sh` before reporting the repo as ready.
- Do not include local absolute paths, private names, unfinished placeholders, or machine-specific state in public files.
