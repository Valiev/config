#!/usr/bin/env bash
mode=$(defaults read -g AppleInterfaceStyle 2>/dev/null || echo "Light")
cache="${TMPDIR:-/tmp}/tmux-appearance"
last=$(cat "$cache" 2>/dev/null)
if [ "$mode" != "$last" ]; then
  printf '%s' "$mode" > "$cache"
  tmux source-file ~/.tmux.conf
fi
