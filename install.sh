#!/usr/bin/env bash
set -euo pipefail

# Claude Workflow Architect — Installer
# Installs the /workflow slash command for Claude Code

COMMANDS_DIR="$HOME/.claude/commands"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# If running from curl pipe, download to temp first
if [ ! -f "$SCRIPT_DIR/commands/workflow.md" ]; then
  TEMP_DIR=$(mktemp -d)
  echo "Downloading workflow.md..."
  curl -sL "https://raw.githubusercontent.com/LeoPeres/claude-workflow-architect/main/commands/workflow.md" \
    -o "$TEMP_DIR/workflow.md"
  SOURCE="$TEMP_DIR/workflow.md"
else
  SOURCE="$SCRIPT_DIR/commands/workflow.md"
fi

mkdir -p "$COMMANDS_DIR"
cp "$SOURCE" "$COMMANDS_DIR/workflow.md"

echo ""
echo "  Workflow Architect installed!"
echo ""
echo "  Usage: open Claude Code in any project and type:"
echo "    /workflow              — analyze project and show available workflows"
echo "    /workflow qa           — generate QA workflow"
echo "    /workflow performance  — generate Performance workflow"
echo "    /workflow security-hardening — generate Security workflow"
echo ""
echo "  Installed to: $COMMANDS_DIR/workflow.md"
echo ""
