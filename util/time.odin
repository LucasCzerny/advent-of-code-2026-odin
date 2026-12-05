package util

import "core:log"
import "core:time"

bench :: proc(label: string, solution_proc: $T, input: string, n := 1000) {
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
	if mus < 1000 {
		log.infof("Average runtime for %s: %fμs", label, mus)
		return
	}

	ms := time.duration_milliseconds(average_duration)
	if ms < 1000 {
		log.infof("Average runtime for %s: %fms", label, ms)
		return
	}

	s := time.duration_seconds(average_duration)
	if s < 60 {
		log.infof("Average runtime for %s: %fs", label, s)
		return
	}

	// I hope this never happens ._.
	log.infof("Average runtime for %s: %fmin", label, s / 60)
}
