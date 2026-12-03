package day3

is_tree :: proc(idx: int, input: string) -> bool {
	return input[idx] == '#'
}

is_tree_bounds_check :: proc(idx: int, input: string) -> bool {
	if idx >= len(input) {
		return false
	}

	return input[idx] == '#'
}

move_down :: proc(idx, y_diff, size: int) -> int {
	return idx + y_diff * (size + 1)
}

move :: proc(idx, x_diff, y_diff, size: int) -> int {
	return idx + x_diff + y_diff * (size + 1)
}
