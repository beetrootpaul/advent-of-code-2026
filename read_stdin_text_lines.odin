package common

import "core:strings"


read_stdin_text_lines :: proc() -> []string {
	data := read_stdin()
	defer delete(data)

	lines := strings.split_lines(string(data), context.temp_allocator)
	cloned_lines := make([]string, len(lines))
	for line, i in lines {
		cloned_lines[i] = strings.clone(line)
	}
	return cloned_lines
}
