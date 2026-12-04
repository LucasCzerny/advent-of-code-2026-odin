package day2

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

	util.ensure_sample_is_correct(part1, "day2/input/sample1.txt", 11)
	util.ensure_sample_is_correct(part1, "day2/input/sample2.txt", 30)
	util.ensure_sample_is_correct(part1, "day2/input/sample3.txt", 35)
	log.info("All sample tests for part 1 passed")

	util.ensure_sample_is_correct(part2, "day2/input/sample4.txt", 32)
	util.ensure_sample_is_correct(part2, "day2/input/sample5.txt", 33)
	util.ensure_sample_is_correct(part2, "day2/input/sample6.txt", 55)
	util.ensure_sample_is_correct(part2, "day2/input/sample7.txt", 103)
	log.info("All sample tests for part 2 passed")

	input := util.load_input("day2/input/input.txt", ensure_no_trailing_newline = true)
	defer delete(input)

	part1_solution := part1(input)
	log.infof("Solution for part 1: %d", part1_solution)
	when !ODIN_DEBUG do util.bench(part1, input)

	part2_solution := part2(input)
	log.infof("Solution for part 2: %d", part2_solution)
	when !ODIN_DEBUG do util.bench(part2, input)
}
