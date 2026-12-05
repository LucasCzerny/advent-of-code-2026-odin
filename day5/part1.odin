package day5

import "core:log"

part1 :: proc(input: string) -> int {
	buttons := parse(input)
	defer delete(buttons)

	seen := make(map[int]bool)
	defer delete(seen)

	has_key: bool
	sum := 0

	for btn1 in buttons {
		if btn1.op != .Append && (btn1.op != .Replace || btn1.a != 0) {
			continue
		}

		t1 := press_button(0, btn1)

		for btn2 in buttons {
			t2 := press_button(t1, btn2)
			if t2 not_in seen {
				sum += t2
				seen[t2] = true
			}

			for btn3 in buttons {
				t3 := press_button(t2, btn3)
				if t3 not_in seen {
					sum += t3
					seen[t3] = true
				}

				log.assertf(
					get_num_digits(t3) <= MAX_DIGITS,
					"Increase MAX_DIGITS (t3 had %d digits)",
					get_num_digits(t3),
				)
			}
		}
	}

	return sum
}
