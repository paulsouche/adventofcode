#!/usr/bin/env bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"

file=$(check_args "$@") || exit 1

declare -A position=([r]=0 [o]=1 [y]=2 [g]=3 [b]=4 [v]=5)
cycle=${#position[@]}

declare -A count
program=$(<"$file")

for (( k = 0; k < ${#program}; k++ )); do
  gate=${program:k:1}
  count[$gate]=$(( ${count[$gate]:-0} + 1 ))
done

current=${position[r]}
total=0

for gate in r v b g y o; do
  n=${count[$gate]:-0}
  (( n == 0 )) && continue

  target=${position[$gate]}
  steps=$(( (target - current + cycle - 1) % cycle + 1 ))
  total=$(( total + steps + (n - 1) * cycle ))
  current=$target
done

echo "$total"
