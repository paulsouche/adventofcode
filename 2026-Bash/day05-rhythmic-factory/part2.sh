#!/usr/bin/env bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

file=$(check_args "$@") || exit 1

MAX_SCREEN=9999

read_buttons "$file" buttons

declare -A seen=([0]=1)
todo=(0)

while (( ${#todo[@]} > 0 )); do
  value=${todo[-1]}
  unset 'todo[-1]'

  for button in "${buttons[@]}"; do
    press "$value" "$button"
    (( screen > MAX_SCREEN )) && continue
    [[ -n ${seen[$screen]:-} ]] && continue
    seen[$screen]=1
    todo+=("$screen")
  done
done

sum "${!seen[@]}"
