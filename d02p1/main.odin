package d01pA

import common ".."
import "core:fmt"
import "core:mem"
import "core:slice"
import "core:strconv"
import "core:strings"

IdCount :: struct {
	id:    int,
	count: int,
}

//
// https://adventofcode.com/2026/day/2
//
// Part 1.
//
main :: proc() {
	track: mem.Tracking_Allocator
	mem.tracking_allocator_init(&track, context.allocator)
	context.allocator = mem.tracking_allocator(&track)
	defer {
		if len(track.allocation_map) > 0 {
			fmt.eprintf("=== %v allocations not freed: ===\n", len(track.allocation_map))
			for _, entry in track.allocation_map {
				fmt.eprintf("- %v bytes @ %v\n", entry.size, entry.location)
			}
		}
		mem.tracking_allocator_destroy(&track)
	}

	//
	// The actual implementation.
	//

	lines := common.read_stdin_text_lines()
	defer {
		for line in lines {delete(line)}
		delete(lines)
	}

	curr_pos := 0
	loops := 0

	for char in lines[0] {
		next_pos := strings.index_rune("roygbv", char)
		ensure(next_pos >= 0)

		if next_pos > curr_pos {
			curr_pos = next_pos
		} else {
			curr_pos = next_pos
			loops += 1
		}
	}

	fmt.println("ANSWER:", loops * 6 + curr_pos)

	// The waypoints order is:
	//
	//     roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv...
	//
	// Let's treat them as numbers from 0 to 6. In such case, robot
	// going from waypoiny `g`` to the next `o` is the same as adding
	// 4 to 3 and dividing modulo 6, which gives 1. And to count the
	// distance taken over the robot's whole program, we should also
	// count amount of times the number goes around through 0.

}
