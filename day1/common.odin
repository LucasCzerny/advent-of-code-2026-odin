package day1

next_num :: proc(input: string, width: int, idx: ^int) -> int {
	num := 0

	for i in 0 ..< width {
		c := input[idx^ + i]
		num = num * 10 + int(c - '0')
	}

	// skip \n
	idx^ += width + 1

	return num
}
