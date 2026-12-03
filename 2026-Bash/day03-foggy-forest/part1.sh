#!/usr/bin/env bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"

file=$(check_args "$@") || exit 1

declare -A tree
trees=()
max_x=0
y=0

while IFS= read -r line || [[ -n $line ]]; do
  for (( x = 0; x < ${#line}; x++ )); do
    if [[ ${line:x:1} == '#' ]]; then
      tree["$x,$y"]=1
      trees+=("$x,$y")
      (( x > max_x )) && max_x=$x
    fi
  done
  y=$(( y + 1 ))
done < "$file"

squares=0

for t in "${trees[@]}"; do
  x=${t%,*}
  y=${t#*,}
  for (( i = 1; x + i <= max_x; i++ )); do
    if [[ -n ${tree["$((x + i)),$y"]:-} &&
          -n ${tree["$x,$((y + i))"]:-} &&
          -n ${tree["$((x + i)),$((y + i))"]:-} ]]; then
      squares=$(( squares + 1 ))
    fi
  done
done

echo "$squares"
