#!/bin/bash
input=$(cat)

MODEL=$(echo "$input" | jq -r '.model.display_name')
EFFORT=$(echo "$input" | jq -r '.effort.level // "n/a"')
PCT=$(echo "$input" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
SESSION=$(echo "$input" | jq -r '.session_id // "n/a"' | cut -c1-8)

# ANSI colors
RESET=$'\e[0m'
DIM=$'\e[2m'
YELLOW=$'\e[33m'
RED=$'\e[31m'
COPPER=$'\e[38;2;215;119;87m'

# context % is monochrome until it crosses a warning threshold
if [ "$PCT" -ge 80 ]; then
  PCT_COLOR=$RED
elif [ "$PCT" -ge 50 ]; then
  PCT_COLOR=$YELLOW
else
  PCT_COLOR=""
fi

SEP="${DIM}·${RESET}"
printf "%s %s %s%s%%%s %s %s %s %s\n" \
  "${COPPER}${MODEL}${RESET}" "$SEP" \
  "$PCT_COLOR" "$PCT" "$RESET" "$SEP" \
  "$EFFORT" "$SEP" \
  "$SESSION"
