package day1

import "core:log"

import "../util"

test_part1 :: proc() {
	util.ensure_sample_is_correct(part1, "day1/input/sample.txt", 186276)
	log.info("All sample tests for part 1 passed")
}

test_part2 :: proc() {
	util.ensure_sample_is_correct(part2, "day1/input/sample.txt", 193050)
	log.info("All sample tests for part 2 passed")
}
