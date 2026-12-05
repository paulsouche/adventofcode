#!/usr/bin/env bash

set -euo pipefail
export LC_ALL=C

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

file=$(check_args "$@") || exit 1

chain=""

while IFS= read -r line || [[ -n $line ]]; do
  chain+=$line
done < "$file"

smallest_period "$chain"
