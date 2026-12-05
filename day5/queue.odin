package day5

QUEUE_CAP :: 10000

Queue :: struct {
	arr:   [QUEUE_CAP]int,
	first: int,
	last:  int,
}

make_queue :: proc() -> Queue {
	return Queue{{}, 0, 0}
}

enqueue :: proc(queue: ^Queue, time: int) {
	queue.arr[queue.last] = time
	queue.last = queue.last + 1
}

pop :: proc(queue: ^Queue) -> int {
	time := queue.arr[queue.first]
	queue.first = queue.first + 1
	return time
}
