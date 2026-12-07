package day6

import "core:fmt"
import "core:log"

add_connection :: proc(connections: ^[dynamic][4]int, from, to: int, num_lights: ^int) {
	_max := max(from, to)
	if _max >= len(connections) {
		resize(connections, _max)
	}

	for &light, i in connections[from - 1] {
		if light == 0 {
			light = to

			if i == 0 {
				num_lights^ += 1
			}

			break
		}
	}

	for &light, i in connections[to - 1] {
		if light == 0 {
			light = from

			if i == 0 {
				num_lights^ += 1
			}

			break
		}
	}
}

parse :: proc(input: string) -> ([dynamic][4]int, int) {
	connections := make([dynamic][4]int)
	num_lights := 0

	current_num := 0
	origin := 0

	// TODO: time diff between u8 and rune
	for i in 0 ..< len(input) {
		c := input[i]

		if c == ',' {
			add_connection(&connections, origin, current_num, &num_lights)
			current_num = 0
			continue
		} else if c == '\n' {
			add_connection(&connections, origin, current_num, &num_lights)
			origin = 0
			current_num = 0
			continue
		} else if c == '-' {
			origin = current_num
			current_num = 0
			continue
		}

		digit := int(c - '0')
		current_num = current_num * 10 + digit
	}

	return connections, num_lights
}

find_corner :: proc(connections: [dynamic][4]int) -> int {
	for c, i in connections {
		if c[2] == 0 {
			return i + 1
		}
	}

	log.panic("No corner found :(")
}

find_overlapping_connection :: proc(
	connections: [dynamic][4]int,
	first, second: int,
) -> (
	int,
	int,
	int,
) {
	for light1, i in connections[first - 1] {
		if light1 == 0 {
			continue
		}

		for light2, j in connections[second - 1] {
			if light1 == light2 {
				return light1, i, j
			}
		}
	}

	log.panic("No overlapping connection found :(")
}

print_board :: proc(board: []int, side: int) {
	for y in 0 ..< side {
		for x in 0 ..< side {
			light := board[y * side + x]
			fmt.printf("%4.0f ", f32(light))
		}

		fmt.println("")
	}
}
