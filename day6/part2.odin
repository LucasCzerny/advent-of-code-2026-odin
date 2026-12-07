package day6

import "core:log"
import "core:math"
import "core:time"

part2 :: proc(input: string) -> [2]int {
	connections, num_lights := parse(input)
	defer delete(connections)

	side := int(math.sqrt(f32(num_lights)))

	board := make([]int, num_lights)
	defer delete(board)

	corner := find_corner(connections)
	board[0] = corner

	pos_1, pos_2, pos_3, pos_2026: [2]int

	for i in 1 ..< side + side - 1 {
		start: [2]int
		if i < side {
			start = {i, 0}
		} else {
			start = {side, i - side}
		}

		// inner
		num_inner := i if i < side else 2 * side - i
		for j in 1 ..< num_inner {
			pos := start + {-1, 1} * j

			above_pos := pos + {0, -1}
			left_pos := pos + {-1, 0}

			above := board[above_pos.y * side + above_pos.x]
			left := board[left_pos.y * side + left_pos.x]

			insert_id, above_idx, left_idx := find_overlapping_connection(connections, above, left)

			if insert_id == 1 {
				pos_1 = pos
			} else if insert_id == 2 {
				pos_2 = pos
			} else if insert_id == 3 {
				pos_3 = pos
			} else if insert_id == 2026 {
				pos_2026 = pos
			}

			board[pos.y * side + pos.x] = insert_id

			connections[above - 1][above_idx] = 0
			connections[left - 1][left_idx] = 0

			for &light in connections[insert_id - 1] {
				if light == above || light == left {
					light = 0
				}
			}
		}

		if i >= side {
			continue
		}

		// outer
		for j := 0; j <= i; j += i {
			pos := start + {-1, 1} * j

			above_pos := pos + {0, -1}
			left_pos := pos + {-1, 0}
			neighbor_pos := left_pos if above_pos.y < 0 else above_pos

			neighbor := board[neighbor_pos.y * side + neighbor_pos.x]

			for &light_neighbor in connections[neighbor - 1] {
				if light_neighbor != 0 {
					board[pos.y * side + pos.x] = light_neighbor

					if light_neighbor == 1 {
						pos_1 = pos
					} else if light_neighbor == 2 {
						pos_2 = pos
					} else if light_neighbor == 3 {
						pos_3 = pos
					} else if light_neighbor == 2026 {
						pos_2026 = pos
					}

					for &light in connections[light_neighbor - 1] {
						if light == neighbor {
							light = 0
						}
					}

					light_neighbor = 0
					break
				}
			}
		}
	}

	SHOULD_BE := [3][2]int{{47, 30}, {29, 59}, {56, 35}}
	FROM_1_TO_2_SHOULD_BE := SHOULD_BE[1] - SHOULD_BE[0]

	from_1_to_2 := pos_2 - pos_1

	num_rotations := 0
	should_flip_x := false
	should_flip_y := false

	for _ in 0 ..< 4 {
		x_flipped := from_1_to_2.x == -FROM_1_TO_2_SHOULD_BE.x
		y_flipped := from_1_to_2.y == -FROM_1_TO_2_SHOULD_BE.y
		if x_flipped && y_flipped {
			should_flip_x = true
			should_flip_y = true
			break
		} else if !x_flipped && y_flipped {
			should_flip_y = true
			break
		} else if x_flipped && !y_flipped {
			should_flip_x = true
			break
		}

		old_x := from_1_to_2.x
		from_1_to_2.x = -from_1_to_2.y
		from_1_to_2.y = old_x

		num_rotations += 1

		if from_1_to_2 == FROM_1_TO_2_SHOULD_BE {
			break
		}
	}

	for _ in 0 ..< num_rotations {
		old_x := pos_2026.x
		pos_2026.x = side - pos_2026.y
		pos_2026.y = old_x

		old_x = pos_1.x
		pos_1.x = side - pos_1.y
		pos_1.y = old_x
	}

	if should_flip_x {
		pos_1.x = side - pos_1.x
		pos_2026.x = side - pos_2026.x
	}
	if should_flip_y {
		pos_1.y = side - pos_1.y
		pos_2026.y = side - pos_2026.y
	}

	offset := SHOULD_BE[0] - pos_1
	pos_2026 += offset

	return pos_2026
}
