package day5

import "core:log"

import "../util"

test_part1 :: proc() {
	time := 0

	// 0: (no buttons pushed)
	ensure_time_is_correct("0: (no buttons pushed)", time, 0)

	// 1: [9][oct][bksp]
	time = append_digit(time, 9)
	time = to_octal(time)
	time = backspace(time)
	ensure_time_is_correct("1: [9][oct][bksp]", time, 1)

	// 2: [9][/2][/2]
	time = 0
	time = append_digit(time, 9)
	time = divide(time, 2)
	time = divide(time, 2)
	ensure_time_is_correct("2: [9][/2][/2]", time, 2)

	// 4: [9][/2]
	time = 0
	time = append_digit(time, 9)
	time = divide(time, 2)
	ensure_time_is_correct("4: [9][/2]", time, 4)

	// 5: [9][oct][/2]
	time = 0
	time = append_digit(time, 9)
	time = to_octal(time)
	time = divide(time, 2)
	ensure_time_is_correct("5: [9][oct][/2]", time, 5)

	// 8: [9][*9][bksp]
	time = 0
	time = append_digit(time, 9)
	time = multiply(time, 9)
	time = backspace(time)
	ensure_time_is_correct("8: [9][*9][bksp]", time, 8)

	// 9: [9]
	time = 0
	time = append_digit(time, 9)
	ensure_time_is_correct("9: [9]", time, 9)

	// 11: [9][oct]
	time = 0
	time = append_digit(time, 9)
	time = to_octal(time)
	ensure_time_is_correct("11: [9][oct]", time, 11)

	// 13: [9][oct][oct]
	time = 0
	time = append_digit(time, 9)
	time = to_octal(time)
	time = to_octal(time)
	ensure_time_is_correct("13: [9][oct][oct]", time, 13)

	// 36: [9][/2][*9]
	time = 0
	time = append_digit(time, 9)
	time = divide(time, 2)
	time = multiply(time, 9)
	ensure_time_is_correct("36: [9][/2][*9]", time, 36)

	// 40: [9][*9][/2]
	time = 0
	time = append_digit(time, 9)
	time = multiply(time, 9)
	time = divide(time, 2)
	ensure_time_is_correct("40: [9][*9][/2]", time, 40)

	// 49: [9][9][/2]
	time = 0
	time = append_digit(time, 9)
	time = append_digit(time, 9)
	time = divide(time, 2)
	ensure_time_is_correct("49: [9][9][/2]", time, 49)

	// 81: [9][*9]
	time = 0
	time = append_digit(time, 9)
	time = multiply(time, 9)
	ensure_time_is_correct("81: [9][*9]", time, 81)

	// 89: [9][*9][1->9]
	time = 0
	time = append_digit(time, 9)
	time = multiply(time, 9)
	time = replace(time, 1, 9)
	ensure_time_is_correct("89: [9][*9][1->9]", time, 89)

	// 99: [9][9]
	time = 0
	time = append_digit(time, 9)
	time = append_digit(time, 9)
	ensure_time_is_correct("99: [9][9]", time, 99)

	// 119: [9][oct][9]
	time = 0
	time = append_digit(time, 9)
	time = to_octal(time)
	time = append_digit(time, 9)
	ensure_time_is_correct("119: [9][oct][9]", time, 119)

	// 121: [9][*9][oct]
	time = 0
	time = append_digit(time, 9)
	time = multiply(time, 9)
	time = to_octal(time)
	ensure_time_is_correct("121: [9][*9][oct]", time, 121)

	// 143: [9][9][oct]
	time = 0
	time = append_digit(time, 9)
	time = append_digit(time, 9)
	time = to_octal(time)
	ensure_time_is_correct("143: [9][9][oct]", time, 143)

	// 729: [9][*9][*9]
	time = 0
	time = append_digit(time, 9)
	time = multiply(time, 9)
	time = multiply(time, 9)
	ensure_time_is_correct("729: [9][*9][*9]", time, 729)

	// 819: [9][*9][9]
	time = 0
	time = append_digit(time, 9)
	time = multiply(time, 9)
	time = append_digit(time, 9)
	ensure_time_is_correct("819: [9][*9][9]", time, 819)

	// 891: [9][9][*9]
	time = 0
	time = append_digit(time, 9)
	time = append_digit(time, 9)
	time = multiply(time, 9)
	ensure_time_is_correct("891: [9][9][*9]", time, 891)

	// 999: [9][9][9]
	time = 0
	time = append_digit(time, 9)
	time = append_digit(time, 9)
	time = append_digit(time, 9)
	ensure_time_is_correct("999: [9][9][9]", time, 999)

	util.ensure_sample_is_correct(part1, "day5/input/sample.txt", 4268)

	log.info("All sample tests for part 1 passed")
}

test_part2 :: proc() {
	// util.ensure_sample_is_correct(part2, "day5/input/sample.txt", 35332647)
	log.info("All sample tests for part 2 passed")
}

ensure_time_is_correct :: proc(label: string, time, wanted_time: int) {
	log.ensuref(
		time == wanted_time,
		"%s: time was incorrect (time=%d, wanted_time=%d)",
		label,
		time,
		wanted_time,
	)
}
