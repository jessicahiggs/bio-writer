#!/usr/bin/env bash
# Count characters and words in a bio, for verifying it fits a hard cap.
# Usage: scripts/count.sh "the bio text"
#    or: echo "the bio text" | scripts/count.sh
set -euo pipefail

if [ "$#" -ge 1 ]; then
  text="$1"
else
  text="$(cat)"
fi

# -m counts characters; printf (no trailing newline) avoids an off-by-one.
chars="$(printf '%s' "$text" | wc -m | tr -d ' ')"
words="$(printf '%s' "$text" | wc -w | tr -d ' ')"

echo "characters: $chars"
echo "words: $words"
