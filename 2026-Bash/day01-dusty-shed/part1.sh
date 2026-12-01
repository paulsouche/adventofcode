#!/usr/bin/env bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

file=$(check_args "$@") || exit 1

declare -A count
count_occurrences "$file" count

more_frequent() {
  (( $1 > $3 || ($1 == $3 && $2 < $4) ))
}

id_numbers=()
first3_by count more_frequent id_numbers

print_result "${id_numbers[@]}"
