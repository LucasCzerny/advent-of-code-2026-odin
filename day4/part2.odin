package day4

part2 :: proc(input: string) -> int {
	n_with_newlines := len(input)

	buf := make([dynamic]u8)
	defer delete(buf)

	for i in 0 ..< n_with_newlines {
		c := input[i]
		if c != '\n' {
			append(&buf, c)
		}
	}

	n := len(buf)

	for p in 1 ..= n {
		valid := true

		non_question_mark_char := false
		for i in 0 ..< p {
			c := buf[i]

			for j := i + p; j < n; j = j + p {
				if buf[j] == '?' {
					continue
				}

				if c == '?' {
					c = buf[j]
					continue
				}

				if c != buf[j] {
					valid = false
					break
				}
			}

			non_question_mark_char |= c != '?'

			if !valid {
				break
			}
		}

		if valid && non_question_mark_char {
			return p
		}
	}

	return -1
}
