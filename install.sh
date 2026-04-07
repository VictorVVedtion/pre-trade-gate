#!/usr/bin/env bash
set -euo pipefail
mkdir -p ~/.claude/skills/pre-trade-gate
curl -fsSL https://raw.githubusercontent.com/VictorVVedtion/pre-trade-gate/main/skills/pre-trade-gate/SKILL.md \
  > ~/.claude/skills/pre-trade-gate/SKILL.md
echo "pre-trade-gate installed to ~/.claude/skills/"
