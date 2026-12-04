package day2

c_to_idx :: proc(c: rune) -> rune {
	return c - 'b'
}

next_pos :: proc(pos: int) -> int {
	return (pos + 1) % N
}

prev_pos :: proc(pos: int) -> int {
	return pos - 1 if pos != 0 else pos + (N - 1)
}
