#!/bin/bash
# PreToolUse hook: Block destructive bash commands

COMMAND=$(cat | jq -r '.tool_input.command // ""')

# Block rm -rf patterns
if echo "$COMMAND" | grep -qE 'rm\s+-rf|rm\s+--recursive\s+-f'; then
  jq -n '{
    "hookSpecificOutput": {
      "hookEventName": "PreToolUse",
      "permissionDecision": "deny",
      "permissionDecisionReason": "Destructive rm -rf command blocked. Use git to manage file deletion."
    }
  }'
  exit 0
fi

# Block force push to main/master
if echo "$COMMAND" | grep -qE 'git push.*(--force|-f).*(main|master)'; then
  jq -n '{
    "hookSpecificOutput": {
      "hookEventName": "PreToolUse",
      "permissionDecision": "deny",
      "permissionDecisionReason": "Force push to main/master is not allowed."
    }
  }'
  exit 0
fi

exit 0
