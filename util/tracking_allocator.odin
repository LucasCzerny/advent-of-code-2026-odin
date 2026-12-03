package util

import "core:log"
import "core:mem"

tracking_allocator: mem.Tracking_Allocator

setup_tracking_allocator :: proc() -> mem.Allocator {
	mem.tracking_allocator_init(&tracking_allocator, context.allocator)
	return mem.tracking_allocator(&tracking_allocator)
}

print_tracking_allocator_results :: proc() {
	for _, entry in tracking_allocator.allocation_map {
		log.warnf("%v leaked %d bytes", entry.location, entry.size)
	}

	for entry in tracking_allocator.bad_free_array {
		log.warnf("%v bad free on %v", entry.location, entry.memory)
	}
}
