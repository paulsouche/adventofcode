#!/usr/bin/env bash

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"

assert part1 input_test1.txt 16
assert part1 input_test2.txt 31

./part1.sh "./input.txt"

assert part2 input_test1.txt 29
assert part2 input_test2.txt 16

./part2.sh "./input.txt"
