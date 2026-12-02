#!/usr/bin/env bash

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"

assert part1 input_test1.txt 16
assert part1 input_test2.txt 11
assert part1 input_test3.txt 30
assert part1 input_test4.txt 35
assert part1 input_test5.txt 16
assert part1 input_test6.txt 21
assert part1 input_test7.txt 37
assert part1 input_test8.txt 23

./part1.sh "./input.txt"

assert part2 input_test1.txt 25
assert part2 input_test2.txt 31
assert part2 input_test3.txt 31
assert part2 input_test4.txt 35
assert part2 input_test5.txt 32
assert part2 input_test6.txt 33
assert part2 input_test7.txt 55
assert part2 input_test8.txt 103

./part2.sh "./input.txt"
