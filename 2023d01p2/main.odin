package d01pA

import common ".."
import "core:fmt"
import "core:strings"

// AI-generated solution for the sake of testing, based on my own 2023 C++ solution.
//
// https://adventofcode.com/2023/day/1
//
main :: proc() {
	data := common.read_stdin()
	defer delete(data)

	digits_as_text := [10]string{
		"zero", "one", "two", "three", "four",
		"five", "six", "seven", "eight", "nine",
	}
	digits_as_numeric := [10]string{
		"0", "1", "2", "3", "4",
		"5", "6", "7", "8", "9",
	}

	sum_of_calibration_values := 0
	remaining := string(data)

	for line in strings.split_lines_iterator(&remaining) {
		fmt.printfln("\nLine is: %s", line)

		first_digit_pos := max(int)
		last_digit_pos := -1
		first_digit := -1
		last_digit := -1

		for digit in 0..<10 {
			if pos := strings.index(line, digits_as_numeric[digit]); pos != -1 {
				if pos <= first_digit_pos {
					first_digit_pos = pos
					first_digit = digit
				}
			}
			if pos := strings.last_index(line, digits_as_numeric[digit]); pos != -1 {
				if pos >= last_digit_pos {
					last_digit_pos = pos
					last_digit = digit
				}
			}

			if pos := strings.index(line, digits_as_text[digit]); pos != -1 {
				if pos <= first_digit_pos {
					first_digit_pos = pos
					first_digit = digit
				}
			}
			if pos := strings.last_index(line, digits_as_text[digit]); pos != -1 {
				end_pos := pos + len(digits_as_text[digit]) - 1
				if end_pos >= last_digit_pos {
					last_digit_pos = end_pos
					last_digit = digit
				}
			}
		}

		if first_digit >= 0 && last_digit >= 0 {
			calibration_value := first_digit * 10 + last_digit
			fmt.printfln("Next calibration value: %d", calibration_value)
			sum_of_calibration_values += calibration_value
		} else {
			fmt.println("There is no calibration value for this line")
		}
	}

	fmt.printfln("\nSum of all calibration values: %d", sum_of_calibration_values)
}