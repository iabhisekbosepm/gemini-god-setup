#!/bin/bash
# Hook: Notification — System notification on macOS
# Sends native notification when Gemini needs attention

set -euo pipefail

INPUT=$(cat)
TYPE=$(echo "$INPUT" | jq -r '.type // "info"')

# macOS notification
if command -v osascript &>/dev/null; then
  case "$TYPE" in
    permission_prompt)
      osascript -e 'display notification "Gemini CLI needs permission" with title "Gemini God Setup"' 2>/dev/null || true
      ;;
    idle_prompt)
      osascript -e 'display notification "Gemini CLI is waiting for input" with title "Gemini God Setup"' 2>/dev/null || true
      ;;
  esac
fi

echo '{"decision": "allow"}'
