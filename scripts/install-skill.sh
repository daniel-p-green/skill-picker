#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skill_name="skill-picker"
skill_src="$repo_root/skill/$skill_name"
skills_dir="${CODEX_HOME:-$HOME/.codex}/skills"
target="$skills_dir/$skill_name"

if [[ ! -f "$skill_src/SKILL.md" ]]; then
  printf 'ERROR: missing skill payload at %s\n' "$skill_src" >&2
  exit 1
fi

mkdir -p "$skills_dir"

if [[ -e "$target" && ! -L "$target" ]]; then
  printf 'ERROR: refusing to overwrite non-symlink skill at %s\n' "$target" >&2
  printf 'Move it aside or install manually if you want to replace it.\n' >&2
  exit 1
fi

ln -sfn "$skill_src" "$target"
printf 'Installed %s at %s -> %s\n' "$skill_name" "$target" "$skill_src"
printf 'Restart or refresh Codex so the skill inventory includes $%s.\n' "$skill_name"
