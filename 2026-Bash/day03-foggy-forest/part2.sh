#!/usr/bin/env bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"

file=$(check_args "$@") || exit 1

declare -A tree row col
rown=()
coln=()
max_x=0
y=0

while IFS= read -r line || [[ -n $line ]]; do
  rown[y]=0
  for (( x = 0; x < ${#line}; x++ )); do
    if [[ ${line:x:1} == '#' ]]; then
      tree["$x,$y"]=1
      row["$y,${rown[y]}"]=$x
      rown[y]=$(( rown[y] + 1 ))
      col["$x,${coln[x]:-0}"]=$y
      coln[x]=$(( ${coln[x]:-0} + 1 ))
      (( x > max_x )) && max_x=$x
    fi
  done
  y=$(( y + 1 ))
done < "$file"
max_y=$(( y - 1 ))

squares=0
for y1 in "${!rown[@]}"; do
  room_down=$(( max_y - y1 ))
  for (( i = 0; i < rown[y1]; i++ )); do
    x1=${row["$y1,$i"]}

    for (( j = i + 1; j < rown[y1]; j++ )); do
      x2=${row["$y1,$j"]}
      (( x2 - x1 > room_down )) && break
      bottom=$(( y1 + x2 - x1 ))
      if [[ -n ${tree["$x1,$bottom"]:-} && -n ${tree["$x2,$bottom"]:-} ]]; then
        squares=$(( squares + 1 ))
      fi
    done

    room_right=$(( max_x - x1 ))
    for (( dx = 1; dx <= x1 && dx < room_down; dx++ )); do
      x2=$(( x1 - dx ))
      max_dy=$(( room_down - dx ))
      (( max_dy > room_right )) && max_dy=$room_right

      for (( k = 0; k < ${coln[x2]:-0}; k++ )); do
        y2=${col["$x2,$k"]}
        dy=$(( y2 - y1 ))
        (( dy > 0 )) || continue
        (( dy > max_dy )) && break
        if [[ -n ${tree["$((x1 + dy)),$((y1 + dx))"]:-} &&
              -n ${tree["$((x2 + dy)),$((y2 + dx))"]:-} ]]; then
          squares=$(( squares + 1 ))
        fi
      done
    done
  done
done

echo "$squares"
