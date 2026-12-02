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
// https://adventofcode.com/2026/day/1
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

	counts := make(map[int]int)
	defer delete(counts)

	for line in lines {
		trimmed := strings.trim_space(line)
		if len(trimmed) == 0 do continue

		value, ok := strconv.parse_int(trimmed, 10)
		ensure(ok)
		counts[value] += 1
	}

	id_counts_entries := make([]IdCount, len(counts))
	defer delete(id_counts_entries)
	i := 0
	for id, count in counts {
		id_counts_entries[i] = IdCount {
			id    = id,
			count = count,
		}
		i += 1
	}

	slice.sort_by(id_counts_entries, proc(a, b: IdCount) -> bool {
		return a.count > b.count
	})
	bottom_3 := id_counts_entries[max(0, len(id_counts_entries) - 3):]

	fmt.println(bottom_3)
	answer := bottom_3[0].id * bottom_3[1].id * bottom_3[2].id

	fmt.println("ANSWER:", answer)
}
