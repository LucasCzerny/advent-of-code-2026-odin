package day3

import "core:log"

part2 :: proc(input: string) -> int {
	size := 0
	for input[size] != '\n' {
		size += 1
	}

	all_trees := make([dynamic][2]int)
	defer delete(all_trees)

	y := 0
	x := 0
	for i in 0 ..< len(input) {
		c := input[i]
		log.assert(c != '\r', "Please use LF for the puzzle input (current: CLRF)")

		if c == '\n' {
			x = 0
			y += 1
			continue
		}

		if c == '#' {
			append(&all_trees, [2]int{x, y})
		}

		x += 1
	}

	n := len(all_trees)

	num_rects := 0
	for i in 0 ..< n {
		pos := all_trees[i]
		for j in i ..< n {
			other_pos := all_trees[j]

			diff := other_pos - pos
			if diff.x <= 0 do continue

			move_x := -diff.y
			move_y := diff.x

			if pos.x + move_x < 0 {
				continue
			}

			bottom_left := (pos.y + move_y) * (size + 1) + (pos.x + move_x)
			bottom_right := (other_pos.y + move_y) * (size + 1) + (other_pos.x + move_x)

			if is_tree_bounds_check(bottom_left, input) &&
			   is_tree_bounds_check(bottom_right, input) {
				num_rects += 1
			}
		}
	}

	return num_rects
}
