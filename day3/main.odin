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

		test_part1()
		test_part2()
	}

	input := util.load_input("day3/input/input.txt", ensure_trailing_newline = true)
	defer delete(input)

	part1_solution := part1(input)
	log.infof("Solution for part 1: %d", part1_solution)

	part2_solution := part2(input)
	log.infof("Solution for part 2: %d", part2_solution)

	when !ODIN_DEBUG {
		util.bench("part 1", part1, input)
		util.bench("part 2", part2, input, n = 100)
	}
}
