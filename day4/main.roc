
import "input.txt" as input_str : Str

char_to_colors = |char| match char {
	'r' => Red
	'o' => Orange
	'y' => Yellow
	'g' => Green
	'b' => Blue
	'v' => Violet
	'?' => Any
	_ => crash ("Failed to parse input")
}

input =
	input_str
		.split_on("\n")
		.map(|line| line.to_utf8().map(char_to_colors))

giant_barcode =
	input_str
		.split_on("\n")
		.map(Str.to_utf8)
		.join()
		.map(char_to_colors)

check_instructions = |instr, barcode| {
	var $instr_idx = 0

	var $any_dict = Dict.empty()

	for x in barcode {
		instr_color = List.get(instr, $instr_idx) ?? Error

		if instr_color == Any {
			dict_color = $any_dict.get($instr_idx) ?? Any

			if dict_color == Any {
				$any_dict = $any_dict.insert($instr_idx, x)
			} else {
				if x != Any and dict_color != x {
					return False
				}
			}
		} else {
			if x != Any and x != instr_color {
				return False
			}
		}

		$instr_idx = ($instr_idx + 1) % instr.len()
	}

	True
}

get_min_instructions = |barcode| {
	for size in 1..=barcode.len() {
		instr = barcode.take_first(size)
		if check_instructions(instr, barcode) {
			return size
		}
	}

	barcode.len()
}

solve = {
	part1 = input.map(get_min_instructions).fold(0, U64.plus)
	part2 = get_min_instructions(giant_barcode)

	(part1, part2)
}

main! = |_| {
	(part1, part2) = solve

	echo!("Part 1: ${part1.to_str()}\n")
	echo!("Part 2: ${part2.to_str()}\n")

	Ok({})
}
