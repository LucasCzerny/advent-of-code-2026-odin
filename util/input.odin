package util

import "core:log"
import "core:os"

load_input :: proc(
	path: string,
	ensure_trailing_newline := false,
	ensure_no_trailing_newline := false,
) -> string {
	input, err := os.read_entire_file(path, context.allocator)
	log.ensuref(err == nil, "Failed to load the input %s (err: %v)", path, err)

	has_trailing_newline := input[len(input) - 1] == '\n'
	missing_trailing_newline := ensure_trailing_newline && !has_trailing_newline
	extra_trailing_newline := ensure_no_trailing_newline && has_trailing_newline

	log.ensuref(!missing_trailing_newline, "The input %s should have a trailing newline", path)
	log.ensuref(!extra_trailing_newline, "The input %s should not have a trailing newline", path)

	return string(input)
}
