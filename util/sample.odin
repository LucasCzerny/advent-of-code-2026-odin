package util

import "core:log"

ensure_sample_is_correct :: proc(solution_proc: $T, path: string, expected: int) {
	input := load_input(path)
	defer delete(input)

	result := solution_proc(input)
	log.ensuref(
		result == expected,
		"Sample %s failed (expected: %d, got: %d)",
		path,
		expected,
		result,
	)
}
