package day6

import "core:log"

import "../util"

test_part1 :: proc() {
	util.ensure_sample_is_correct(part1, "day6/input/sample.txt", 6)
	log.info("All sample tests for part 1 passed")
}
