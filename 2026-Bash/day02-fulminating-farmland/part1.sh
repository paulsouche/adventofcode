#!/usr/bin/env bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"

file=$(check_args "$@") || exit 1

declare -A position=([r]=0 [o]=1 [y]=2 [g]=3 [b]=4 [v]=5)
cycle=${#position[@]}

program=$(<"$file")
current=${position[r]}
total=0

for (( k = 0; k < ${#program}; k++ )); do
  gate=${program:k:1}

  target=${position[$gate]}

  steps=$(( (target - current + cycle - 1) % cycle + 1 ))

  total=$(( total + steps ))
  current=$target
done

echo "$total"
