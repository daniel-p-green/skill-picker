#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skill_name="skill-picker"
skill_dir="$repo_root/skill/$skill_name"
skill_file="$skill_dir/SKILL.md"
openai_file="$skill_dir/agents/openai.yaml"

fail() {
  printf 'ERROR: %s\n' "$1" >&2
  exit 1
}

require_file() {
  [[ -f "$1" ]] || fail "missing file: ${1#$repo_root/}"
}

require_file "$repo_root/README.md"
require_file "$repo_root/LICENSE"
require_file "$repo_root/AGENTS.md"
require_file "$repo_root/scripts/install-skill.sh"
require_file "$repo_root/scripts/check.sh"
require_file "$skill_file"
require_file "$openai_file"

grep -q '^---$' "$skill_file" || fail "SKILL.md missing YAML frontmatter delimiter"
grep -q '^name: skill-picker$' "$skill_file" || fail "SKILL.md missing expected skill name"
grep -q '^description: .*choose, compare, and combine installed skills' "$skill_file" || fail "SKILL.md description lacks concrete trigger language"
grep -q '^## Inventory Boundary$' "$skill_file" || fail "SKILL.md missing inventory boundary"
grep -q '^## Routing Workflow$' "$skill_file" || fail "SKILL.md missing routing workflow"
grep -q '^## Stack Size$' "$skill_file" || fail "SKILL.md missing stack size guidance"
grep -q '^## Selection Heuristics$' "$skill_file" || fail "SKILL.md missing selection heuristics"
grep -q 'Do not invent skill names' "$skill_file" || fail "SKILL.md missing honesty guardrail"

grep -q 'display_name: "Skill Picker"' "$openai_file" || fail "openai.yaml missing display name"
grep -q 'default_prompt: "Use \$skill-picker' "$openai_file" || fail "openai.yaml default prompt must mention $skill-picker"

grep -q './scripts/install-skill.sh' "$repo_root/README.md" || fail "README missing install command"
grep -q './scripts/check.sh' "$repo_root/README.md" || fail "README missing check command"
grep -q 'not an automatic dispatcher' "$repo_root/README.md" || fail "README missing scope boundary"

scan_targets=(
  "$repo_root/README.md"
  "$repo_root/AGENTS.md"
  "$repo_root/scripts/install-skill.sh"
  "$skill_dir"
)

leak_pattern='/Users/danielgreen|[T]ODO|REPLACE_ME|YOUR_|R[o]main'

if grep -RInE "$leak_pattern" "${scan_targets[@]}" >/tmp/skill-picker-check.txt; then
  cat /tmp/skill-picker-check.txt >&2
  fail "public files contain local paths or placeholders"
fi

bash -n "$repo_root/scripts/install-skill.sh"
bash -n "$repo_root/scripts/check.sh"

[[ -x "$repo_root/scripts/check.sh" ]] || fail "scripts/check.sh must be executable"
[[ -x "$repo_root/scripts/install-skill.sh" ]] || fail "scripts/install-skill.sh must be executable"

printf 'OK: %s skill package validated\n' "$skill_name"
