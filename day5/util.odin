package day5

import "core:log"

// odinfmt: disable
MAX_DIGITS :: 10 // 10^11 would not fit in a 32-bit signed int
// time == 0 -> digits == 0 (mathematicians hate this trick)
POWERS_OF_10 := [MAX_DIGITS]int{1, 10, 100, 1000, 10000, 100000, 1000000, 10000000, 100000000, 1000000000}
POWERS_OF_8 := [MAX_DIGITS]int{1, 8, 64, 512, 4096, 32768, 262144, 2097152, 16777216, 134217728}
// odinfmt: enable

Operation :: enum {
	Append,
	Multiply,
	Divide,
	Replace,
	ToOctal,
	Backspace,
}

Button :: struct {
	op: Operation,
	a:  int,
	b:  int,
}

c_to_int :: proc(c: u8) -> int {
	return int(c - '0')
}

parse :: proc(input: string) -> []Button {
	buttons := make([dynamic]Button)

	for i := 0; i < len(input); i += 1 {
		if input[i] != '[' {
			continue
		}

		next1 := input[i + 1]
		next2 := input[i + 2]
		// next3 := input[i + 3]
		next4 := input[i + 4]

		if next1 == '*' {
			append(&buttons, Button{.Multiply, c_to_int(next2), 0})
		} else if next1 == '/' {
			append(&buttons, Button{.Divide, c_to_int(next2), 0})
		} else if next2 == '-' {
			append(&buttons, Button{.Replace, c_to_int(next1), c_to_int(next4)})
		} else if next1 == 'o' {
			append(&buttons, Button{.ToOctal, 0, 0})
		} else if next1 == 'b' {
			append(&buttons, Button{.Backspace, 0, 0})
		} else {
			append(&buttons, Button{.Append, c_to_int(next1), 0})
		}
	}

	return buttons[:]
}

press_button :: proc(time: int, button: Button) -> int {
	switch button.op {
	case .Append:
		return append_digit(time, button.a)
	case .Multiply:
		return multiply(time, button.a)
	case .Divide:
		return divide(time, button.a)
	case .Replace:
		return replace(time, button.a, button.b)
	case .ToOctal:
		return to_octal(time)
	case .Backspace:
		return backspace(time)
	}

	return -1
}

get_num_digits :: proc(time: int) -> int {
	for i in 0 ..< MAX_DIGITS {
		if time < POWERS_OF_10[i] {
			return i
		}
	}

	return MAX_DIGITS
}

append_digit :: proc(time, a: int) -> int {
	return time * 10 + a
}

multiply :: proc(time, a: int) -> int {
	return time * a
}

divide :: proc(time, a: int) -> int {
	return time / a
}

replace :: proc(time, a, b: int) -> int {
	num_digits := get_num_digits(time)
	time := time

	for i in 0 ..< num_digits {
		power_of_10 := POWERS_OF_10[i]
		if (time / power_of_10) % 10 == a {
			time += (b - a) * power_of_10
		}
	}

	return time
}

to_octal :: proc(time: int) -> int {
	// num_digits of decimal number:
	// [1-9]: to_octal adds 1 digit
	// [10-15]: to_octal would add 2 digits
	// ...
	// MAX_DIGITS == 10 -> only if the input has <= 9 digits will it not go over MAX_DIGITS after the conversion

	time := time

	decimal := time
	time = 0

	i := 0
	for decimal > 0 {
		time += (decimal % 8) * POWERS_OF_10[i]
		decimal /= 8
		i += 1
	}

	return time
}

backspace :: proc(time: int) -> int {
	return time / 10
}
