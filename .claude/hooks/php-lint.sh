#!/bin/bash
# PostToolUse hook: Run PHP syntax check after file edits

FILE_PATH=$(cat | jq -r '.tool_input.file_path // .tool_input.path // ""')

# Only check PHP files
if [[ "$FILE_PATH" == *.php ]]; then
  if command -v php &>/dev/null; then
    RESULT=$(php -l "$FILE_PATH" 2>&1)
    EXIT_CODE=$?
    if [ $EXIT_CODE -ne 0 ]; then
      echo "$RESULT" >&2
      exit 2
    fi
  fi
fi

exit 0
