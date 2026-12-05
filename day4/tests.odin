package day4

import "core:log"

import "../util"

test_part1 :: proc() {
	util.ensure_sample_is_correct(part1, "day4/input/sample1.txt", 16)
	log.info("All sample tests for part 1 passed")
}

test_part2 :: proc() {
	util.ensure_sample_is_correct(part2, "day4/input/sample2.txt", 16)
	log.info("All sample tests for part 2 passed")
}
