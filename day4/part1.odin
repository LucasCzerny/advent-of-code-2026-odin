package day4

part1 :: proc(input: string) -> int {
	sum := 0
	start := 0

	for {
		if start >= len(input) - 1 {
			break
		}

		end := start + 1
		for {
			if input[end + 1] == '\n' {
				break
			}
			end += 1
		}

		n := end - start + 1
		period := 0

		for p in 1 ..= n {
			valid := true

			non_question_mark_char := false
			for i in start ..< start + p {
				c := input[i]

				for j := i + p; j <= end; j += p {
					if input[j] == '\n' || input[j] == '?' {
						continue
					}

					if c == '?' {
						c = input[j]
						continue
					}

					if c != input[j] {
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
				period = p
				break
			}
		}

		period = max(period, 1)

		sum += period
		start = end + 2
	}

	return sum
}
