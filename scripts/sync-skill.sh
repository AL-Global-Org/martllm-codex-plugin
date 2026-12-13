#!/usr/bin/env bash
# Refresh the bundled skill from the live one (https://martllm.com/SKILL.md). Then raise "version"
# in plugins/martllm/.codex-plugin/plugin.json and add a CHANGELOG.md line, so `codex plugin marketplace upgrade`
# gives installed copies the new skill.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
curl -fsSL https://martllm.com/SKILL.md -o "$tmp"
head -1 "$tmp" | grep -qx -- '---' || { echo "not a SKILL.md" >&2; exit 1; }
grep -q '^name: martllm$' "$tmp" || { echo "SKILL.md is not the martllm skill" >&2; exit 1; }
cp "$tmp" plugins/martllm/skills/martllm/SKILL.md
git diff --stat -- plugins/martllm/skills/martllm/SKILL.md 2>/dev/null || true
