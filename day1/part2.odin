package day1

import "core:log"
import "core:time"

part2 :: proc(input: string, allocator := context.allocator) -> int {
	width := 0
	base := 1
	for input[width] != '\n' {
		// THANK YOU BILL GATE! WE ALL LOVE CLRF
		when ODIN_DEBUG {
			log.assert(input[width] != '\r', "Please use LF for the puzzle input (current: CLRF)")
		}

		width += 1
		base *= 10
	}

	counts := make([]u8, base, allocator)
	defer delete(counts)

	input_idx := 0
	for input_idx < len(input) {
		num := next_num(input, width, &input_idx)
		counts[num] += 1
	}

	best := [3]int{-1, -1, -1}
	best_counts := [3]u8{max(u8), max(u8), max(u8)}
	input_idx = 0
	for input_idx < len(input) {
		num := next_num(input, width, &input_idx)

		slot := -1
		worst_count := best_counts[0]
		worst_idx := 0
		for i in 0 ..< 3 {
			if best[i] == num {
				slot = i
				break
			}

			if best_counts[i] > worst_count {
				worst_count = best_counts[i]
				worst_idx = i
			}
		}

		if slot == -1 && counts[num] < worst_count {
			best[worst_idx] = num
			best_counts[worst_idx] = counts[num]
		}
	}

	return best[0] * best[1] * best[2]
}
