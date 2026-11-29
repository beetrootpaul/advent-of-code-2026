package common

import "core:fmt"
import "core:os"

read_stdin :: proc() -> []byte {
	data, err := os.read_entire_file(os.stdin, context.allocator)
	if err != nil {
		fmt.eprintln("Failed to read from stdin:", err)
		os.exit(1)
	}
	return data
}
