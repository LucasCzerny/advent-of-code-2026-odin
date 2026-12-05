package day2

import "core:log"

import "../util"

test_part1 :: proc() {
	util.ensure_sample_is_correct(part1, "day2/input/sample1.txt", 11)
	util.ensure_sample_is_correct(part1, "day2/input/sample2.txt", 30)
	util.ensure_sample_is_correct(part1, "day2/input/sample3.txt", 35)
	log.info("All sample tests for part 1 passed")
}

test_part2 :: proc() {
	util.ensure_sample_is_correct(part2, "day2/input/sample4.txt", 32)
	util.ensure_sample_is_correct(part2, "day2/input/sample5.txt", 33)
	util.ensure_sample_is_correct(part2, "day2/input/sample6.txt", 55)
	util.ensure_sample_is_correct(part2, "day2/input/sample7.txt", 103)
	log.info("All sample tests for part 2 passed")
}
