#!/usr/bin/env bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

file=$(check_args "$@") || exit 1

MAX_PRESSES=3

read_buttons "$file" buttons

declare -A seen=([0]=1)
current=(0)

for (( n = 1; n <= MAX_PRESSES; n++ )); do
  declare -A next=()
  for value in "${current[@]}"; do
    for button in "${buttons[@]}"; do
      press "$value" "$button"
      seen[$screen]=1
      next[$screen]=1
    done
  done
  current=("${!next[@]}")
  unset next
done

sum "${!seen[@]}"
