package day2

import "core:log"
import "core:mem"
import "core:os"
import "core:strings"
import "core:time"

USE_SAMPLE_INPUT :: #config(USE_SAMPLE_INPUT, 0)

main :: proc() {
	context.logger = log.create_console_logger(
		opt = {.Level, .Short_File_Path, .Line, .Procedure, .Terminal_Color},
		lowest = .Debug,
	)

	when ODIN_DEBUG {
		tracking_allocator: mem.Tracking_Allocator
		mem.tracking_allocator_init(&tracking_allocator, context.allocator)
		context.allocator = mem.tracking_allocator(&tracking_allocator)

		defer {
			for _, entry in tracking_allocator.allocation_map {
				log.warnf("%v leaked %d bytes", entry.location, entry.size)
			}

			for entry in tracking_allocator.bad_free_array {
				log.warnf("%v bad free on %v", entry.location, entry.memory)
			}
		}
	}

	when USE_SAMPLE_INPUT != 0 {
		builder := strings.builder_make()
		defer strings.builder_destroy(&builder)

		strings.write_string(&builder, "day2/input/sample")
		strings.write_int(&builder, USE_SAMPLE_INPUT)
		strings.write_string(&builder, ".txt")

		input_u8, err := os.read_entire_file(strings.to_string(builder), context.allocator)
		log.ensuref(
			err == nil,
			"Failed to load the sample input. USE_SAMPLE_INPUT must be either 1, 2 or 3 (err: %v)",
			err,
		)
		defer delete(input_u8)
	} else {
		input_u8, err := os.read_entire_file("day2/input/input.txt", context.allocator)
		log.ensuref(
			err == nil,
			"Failed to load the puzzle input (err: %v). Make sure to place your own input in day2/input/input.txt",
			err,
		)
		defer delete(input_u8)
	}

	input := string(input_u8)

	start := time.tick_now()
	part1_solution := part1(input)
	duration := time.tick_since(start)

	log.infof("Solution for part 1: %d", part1_solution)

	mus := time.duration_microseconds(duration)
	ms := time.duration_milliseconds(duration)
	s := time.duration_seconds(duration)
	log.infof("Average runtime: %f microseconds = %f milliseconds = %f seconds", mus, ms, s)

	start = time.tick_now()
	part2_solution := part2(input)
	duration = time.tick_since(start)

	log.infof("Solution for part 2: %d", part2_solution)

	mus = time.duration_microseconds(duration)
	ms = time.duration_milliseconds(duration)
	s = time.duration_seconds(duration)
	log.infof("Average runtime: %f microseconds = %f milliseconds = %f seconds", mus, ms, s)
}
