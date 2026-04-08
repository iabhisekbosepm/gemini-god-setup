#!/bin/bash
# Hook: SessionStart — Load God Setup environment
# Fires on: startup, resume

set -euo pipefail

INPUT=$(cat)
SESSION_SOURCE=$(echo "$INPUT" | jq -r '.source // "unknown"')

# Resolve agents directory — project-level first, then global
AGENTS_DIR=""
if [ -d "${GEMINI_PROJECT_DIR:-}/agents" ]; then
  AGENTS_DIR="$GEMINI_PROJECT_DIR/agents"
elif [ -d "$HOME/.gemini/agents" ]; then
  AGENTS_DIR="$HOME/.gemini/agents"
fi

# Count available agents
AGENT_COUNT=0
if [ -n "$AGENTS_DIR" ]; then
  AGENT_COUNT=$(ls "$AGENTS_DIR/"*.md 2>/dev/null | wc -l | tr -d ' ')
fi

# Output context for Gemini
cat <<EOF
{
  "decision": "allow",
  "additionalContext": "God Setup active. $AGENT_COUNT agents loaded. Use /review, /plan, /security-audit, /pipeline, /gan, /explore, /optimize, /cleanup, /docs, /audit, /fix-build, /quick-fix, /pr-review, /seo-audit, /eval commands."
}
EOF
