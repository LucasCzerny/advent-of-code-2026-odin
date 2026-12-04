package util

import "core:log"
import "core:time"

bench :: proc(solution_proc: $T, input: string, n := 1000) {
	// warmup
	for _ in 0 ..< n {
		solution_proc(input)
	}

	// real shit
	total_duration: time.Duration
	for _ in 0 ..< n {
		start := time.tick_now()
		solution_proc(input)
		total_duration += time.tick_since(start)
	}

	average_duration := total_duration / time.Duration(n)
	mus := time.duration_microseconds(average_duration)
	ms := time.duration_milliseconds(average_duration)
	s := time.duration_seconds(average_duration)

	log.infof("Average runtime: %f microseconds = %f milliseconds = %f seconds", mus, ms, s)
}
