package day2

import "core:log"

part1 :: proc(input: string) -> int {
	// odinfmt: disable
	table := [24]int {
		// b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u, v, w, x, y,
		   4, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 5, 0, 0, 2,
	}
	// odinfmt: enable

	pos := 0
	sum := 0

	for c in input {
		next_pos := table[c - 'b']
		diff := next_pos - pos
		if diff <= 0 {
			diff += 6
		}

		pos = next_pos
		sum += diff
	}

	return sum
}
