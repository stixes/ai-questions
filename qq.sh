#!/usr/bin/env bash

# LLM command to use. Change this to switch providers — include any flags.
#
# Claude:    claude -p
# Gemini:    gemini --response-format=text
# OpenCode:  opencode chat --no-stream --prompt
LLM_CMD="claude -p"

if [ -t 0 ]; then
  # No pipe — stdin is terminal
  if [ $# -eq 0 ]; then
    echo "Usage: cat file | ?? 'prompt' or just ?? 'what do you think?'"
    exit 1
  fi
  exec $LLM_CMD "$*"
else
  # Piped input — combine with optional prompt text
  { cat; echo; echo "$*"; } | $LLM_CMD
fi
