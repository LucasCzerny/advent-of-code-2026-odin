package day6

import "core:log"
import "core:math"
import "core:time"

part1 :: proc(input: string) -> int {
	connections, num_lights := parse(input)
	defer delete(connections)

	side := int(math.sqrt(f32(num_lights)))

	board := make([]int, num_lights)
	defer delete(board)

	corner := find_corner(connections)
	board[0] = corner

	for i in 1 ..< side {
		start := [2]int{i, 0}

		// inner
		for j in 1 ..< i {
			pos := start + {-1, 1} * j

			above_pos := pos + {0, -1}
			left_pos := pos + {-1, 0}

			above := board[above_pos.y * side + above_pos.x]
			left := board[left_pos.y * side + left_pos.x]

			insert_id, above_idx, left_idx := find_overlapping_connection(connections, above, left)

			board[pos.y * side + pos.x] = insert_id

			connections[above - 1][above_idx] = 0
			connections[left - 1][left_idx] = 0

			for &light in connections[insert_id - 1] {
				if light == above || light == left {
					light = 0
				}
			}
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

	// print_board(board, side)

	center := int(side / 2)
	return board[center * side + center]
}
