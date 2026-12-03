package day3

import "core:log"

part1 :: proc(input: string) -> int {
	n := len(input)

	size := 0
	for input[size] != '\n' {
		size += 1
	}

	num_rects := 0
	for i in 0 ..< n {
		log.assert(input[i] != '\r', "Please use LF for the puzzle input (current: CLRF)")
		if !is_tree(i, input) do continue

		j := i
		for input[j] != '\n' {
			j += 1
			if !is_tree_bounds_check(j, input) do continue

			y_diff := j - i
			bottom_left := move_down(i, y_diff, size)
			bottom_right := move_down(j, y_diff, size)

			if is_tree_bounds_check(bottom_left, input) &&
			   is_tree_bounds_check(bottom_right, input) {
				num_rects += 1
			}
		}
	}

	return num_rects
}
