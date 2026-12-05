package day5

import "core:log"

MAX_PRESSES :: 20

part2 :: proc(input: string) -> int {
	buttons := parse(input)
	defer delete(buttons)

	num_buttons := len(buttons)

	visited := make([]bool, 10000)
	defer delete(visited)

	visited[0] = true

	sum := 0

	queue := make_queue()
	enqueue(&queue, 0)

	counter := 0
	for queue.last > queue.first {
		time := pop(&queue)

		for i in 0 ..< num_buttons {
			new_time := press_button(time, buttons[i])

			if new_time > 9999 {
				continue
			}

			if visited[new_time] {
				continue
			}

			visited[new_time] = true
			sum += new_time

			enqueue(&queue, new_time)
		}
	}

	return sum
}
