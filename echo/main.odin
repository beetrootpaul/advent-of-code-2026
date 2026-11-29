package d01pA

import common ".."
import "core:os"

main :: proc() {
	data := common.read_stdin()
	defer delete(data)

	os.write(os.stdout, data)
}
