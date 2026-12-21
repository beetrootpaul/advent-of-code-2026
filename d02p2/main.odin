package d01pA

import common ".."
import "core:fmt"
import "core:mem"
import "core:slice"
import "core:strconv"
import "core:strings"
import "core:unicode/utf8"

IdCount :: struct {
	id:    int,
	count: int,
}

//
// https://adventofcode.com/2026/day/2
//
// Part 2.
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

	runes := utf8.string_to_runes(lines[0], context.temp_allocator)

	// The only thing we need to do is to rearrange the program so
	// the initial `r` of waypoints order `roygbv` is first, then
	// we go from the last (`v` -> `b` -> ...). That will  always
	// maximalize the immediate distances.

	slice.sort_by(runes, proc(a, b: rune) -> bool {
		idx_a := strings.index_rune("rvbgyo", a)
		ensure(idx_a >= 0)
		idx_b := strings.index_rune("rvbgyo", b)
		ensure(idx_b >= 0)
		return idx_a < idx_b
	})
	fmt.println("runes:", runes)

	for rune in runes {
		next_pos := strings.index_rune("roygbv", rune)
		ensure(next_pos >= 0)

		if next_pos > curr_pos {
			curr_pos = next_pos
		} else {
			curr_pos = next_pos
			loops += 1
		}
	}

	fmt.println("ANSWER:", loops * 6 + curr_pos)

}
