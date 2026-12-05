#!/usr/bin/env bash

set -euo pipefail
export LC_ALL=C

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

file=$(check_args "$@") || exit 1

total=0

while IFS= read -r line || [[ -n $line ]]; do
  total=$(( total + $(smallest_period "$line") ))
done < "$file"

echo "$total"
