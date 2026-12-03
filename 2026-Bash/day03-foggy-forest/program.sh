#!/usr/bin/env bash

source "$(dirname "${BASH_SOURCE[0]}")/../common/common.sh"

assert part1 input_test1.txt 1
assert part1 input_test2.txt 1
assert part1 input_test3.txt 1
assert part1 input_test4.txt 1
assert part1 input_test5.txt 2
assert part1 input_test6.txt 2
assert part1 input_test7.txt 2
assert part1 input_test8.txt 2
assert part1 input_test9.txt 5
assert part1 input_test10.txt 30
assert part1 input_test11.txt 0
assert part1 input_test12.txt 0
assert part1 input_test13.txt 0
assert part1 input_test14.txt 5
assert part1 input_test15.txt 0
assert part1 input_test16.txt 91

./part1.sh "./input.txt"

assert part2 input_test1.txt 1
assert part2 input_test2.txt 1
assert part2 input_test3.txt 1
assert part2 input_test4.txt 5
assert part2 input_test5.txt 2
assert part2 input_test6.txt 2
assert part2 input_test7.txt 4
assert part2 input_test8.txt 3
assert part2 input_test9.txt 6
assert part2 input_test10.txt 50
assert part2 input_test11.txt 1
assert part2 input_test12.txt 1
assert part2 input_test13.txt 1
assert part2 input_test14.txt 6
assert part2 input_test15.txt 6
assert part2 input_test16.txt 196

./part2.sh "./input.txt"
