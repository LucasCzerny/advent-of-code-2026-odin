package day2

import "core:log"

N :: 6

next_pos :: proc(pos: int) -> int {
	return (pos + 1) % N
}

prev_pos :: proc(pos: int) -> int {
	return pos - 1 if pos != 0 else pos + (N - 1)
}

part2 :: proc(input: string) -> int {
	// odinfmt: disable
	// sorted by max distance (r = 0, max dist is from r -> v, thus v = 1,, then v -> b, thus b = 2, ...)
	table := [24]int {
		// b, c, d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u, v, w, x, y,
		   2, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 1, 0, 0, 4
	}

	num_occurences := [N]int {
		// r   v   b   g   y   o
		   0, -1, -1, -1, -1, -1
	}
	// odinfmt: enable

	for c in input {
		num_occurences[table[c_to_idx(c)]] += 1
	}

	sum := 0
	diff := N - 1
	for occurence, i in num_occurences {
		if occurence >= 0 {
			if i != 0 do sum += diff
			sum += N * occurence
			diff = N - 1
		} else {
			diff -= 1
		}
	}

	return sum
}
