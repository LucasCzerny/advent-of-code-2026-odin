package day3

import "core:log"

part2 :: proc(input: string) -> int {
	n := len(input)

	size := 0
	for input[size] != '\n' {
		size += 1
	}

	num_rects := 0
	top_right_x := 0
	for i in 0 ..< n {
		log.assert(input[i] != '\r', "Please use LF for the puzzle input (current: CLRF)")

		c := input[i]
		if c == '\n' {
			top_right_x = 0
			continue
		} else if c == '.' {
			top_right_x += 1
			continue
		}

		y_diff := 0
		for j in i + 1 ..< n {
			c := input[j]
			if c == '\n' {
				y_diff += 1
				continue
			} else if c == '.' {
				continue
			}

			x_diff := (j - i) - y_diff * (size + 1)
			if x_diff <= 0 do continue

			move_x := -y_diff
			move_y := x_diff

			bottom_left := move(i, move_x, move_y, size)
			bottom_right := move(j, move_x, move_y, size)

			if top_right_x + move_x < 0 {
				continue
			}

			if is_tree_bounds_check(bottom_left, input) &&
			   is_tree_bounds_check(bottom_right, input) {
				num_rects += 1
			}
		}

		top_right_x += 1
	}

	return num_rects
}
