package day1

import "core:log"
import "core:mem"
import "core:os"
import "core:time"

NUM_RUNS :: 1000
USE_SAMPLE_INPUT :: #config(USE_SAMPLE_INPUT, false)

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

	when USE_SAMPLE_INPUT {
		input_u8, err := os.read_entire_file("day1/input/sample.txt", context.allocator)
		log.ensuref(err == nil, "Failed to load the sample input (err: %v)", err)
		defer delete(input_u8)
	} else {
		input_u8, err := os.read_entire_file("day1/input/input.txt", context.allocator)
		log.ensuref(
			err == nil,
			"Failed to load the puzzle input (err: %v). Make sure to place your own input in day1/input/input.txt",
			err,
		)
		defer delete(input_u8)
	}

	input := string(input_u8)

	part1_solution := part1(input)
	log.infof("Solution for part 1: %d", part1_solution)

	total_duration: time.Duration
	for _ in 0 ..< NUM_RUNS {
		start := time.tick_now()
		part1(input)
		total_duration += time.tick_since(start)
	}
	average_duration := total_duration / NUM_RUNS

	mus := time.duration_microseconds(average_duration)
	ms := time.duration_milliseconds(average_duration)
	s := time.duration_seconds(average_duration)
	log.infof("Average runtime: %f microseconds = %f milliseconds = %f seconds", mus, ms, s)

	part1_solution = part2(input)
	log.infof("Solution for part 2: %d", part1_solution)

	total_duration = 0
	for _ in 0 ..< NUM_RUNS {
		start := time.tick_now()
		part2(input)
		total_duration += time.tick_since(start)
	}
	average_duration = total_duration / NUM_RUNS

	mus = time.duration_microseconds(average_duration)
	ms = time.duration_milliseconds(average_duration)
	s = time.duration_seconds(average_duration)
	log.infof("Average runtime: %f microseconds = %f milliseconds = %f seconds", mus, ms, s)
}
