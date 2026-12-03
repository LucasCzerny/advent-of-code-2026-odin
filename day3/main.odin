package day3

import "core:log"

import "../util"

main :: proc() {
	context.logger = log.create_console_logger(
		opt = {.Level, .Short_File_Path, .Line, .Procedure, .Terminal_Color},
		lowest = .Debug,
	)

	when ODIN_DEBUG {
		context.allocator = util.setup_tracking_allocator()
		defer util.print_tracking_allocator_results()
	}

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

	// util.ensure_sample_is_correct(part2, "day3/input/sample1.txt", 1)
	util.ensure_sample_is_correct(part2, "day3/input/sample11.txt", 1)
	util.ensure_sample_is_correct(part2, "day3/input/sample12.txt", 1)
	util.ensure_sample_is_correct(part2, "day3/input/sample13.txt", 1)
	util.ensure_sample_is_correct(part2, "day3/input/sample14.txt", 6)
	util.ensure_sample_is_correct(part2, "day3/input/sample15.txt", 6)
	util.ensure_sample_is_correct(part2, "day3/input/sample4.txt", 5)
	util.ensure_sample_is_correct(part2, "day3/input/sample16.txt", 196)
	log.info("All sample tests for part 2 passed")

	input := util.load_input("day3/input/input.txt", ensure_trailing_newline = true)
	defer delete(input)

	part1_solution := part1(input)
	log.infof("Solution for part 1: %d", part1_solution)
	when !ODIN_DEBUG do util.time(part1, input)

	part2_solution := part2(input)
	log.infof("Solution for part 2: %d", part2_solution)
	when !ODIN_DEBUG do util.time(part2, input, n = 100)
}
