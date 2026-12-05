package day3

import "core:log"

import "../util"

test_part1 :: proc() {
	util.ensure_sample_is_correct(part1, "day3/input/sample1.txt", 1)
	util.ensure_sample_is_correct(part1, "day3/input/sample2.txt", 1)
	util.ensure_sample_is_correct(part1, "day3/input/sample3.txt", 1)
	util.ensure_sample_is_correct(part1, "day3/input/sample4.txt", 1)
	util.ensure_sample_is_correct(part1, "day3/input/sample5.txt", 2)
	util.ensure_sample_is_correct(part1, "day3/input/sample6.txt", 2)
	util.ensure_sample_is_correct(part1, "day3/input/sample7.txt", 2)
	util.ensure_sample_is_correct(part1, "day3/input/sample8.txt", 2)
	util.ensure_sample_is_correct(part1, "day3/input/sample9.txt", 5)
	util.ensure_sample_is_correct(part1, "day3/input/sample10.txt", 30)
	log.info("All sample tests for part 1 passed")
}

test_part2 :: proc() {
	util.ensure_sample_is_correct(part2, "day3/input/sample1.txt", 1)
	util.ensure_sample_is_correct(part2, "day3/input/sample11.txt", 1)
	util.ensure_sample_is_correct(part2, "day3/input/sample12.txt", 1)
	util.ensure_sample_is_correct(part2, "day3/input/sample13.txt", 1)
	util.ensure_sample_is_correct(part2, "day3/input/sample14.txt", 6)
	util.ensure_sample_is_correct(part2, "day3/input/sample15.txt", 6)
	util.ensure_sample_is_correct(part2, "day3/input/sample4.txt", 5)
	util.ensure_sample_is_correct(part2, "day3/input/sample16.txt", 196)
	log.info("All sample tests for part 2 passed")
}
