#!/usr/bin/env bash

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"

assert part1 input_test.txt 186276

./part1.sh "./input.txt"

assert part2 input_test.txt 193050

./part2.sh "./input.txt"
