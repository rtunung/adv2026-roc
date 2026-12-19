
import "input.txt" as input_str : Str

input = {
	input_str.split_on("\n")
		.map(
			|line| line.to_utf8().map(
				|char|
					match char {
						'#' => Tree
						'.' => Ground
						_ => crash ("Failed to parse input")
					},
			),
		)
}

height = input.len()

width = (input.first().map_ok(List.len) ?? 0)

at_pos = |pos|
	match input.get(pos.y) {
		Err(OutOfBounds) => EndOfMap
		Ok(line) => match line.get(pos.x) {
			Err(OutOfBounds) => EndOfMap
			Ok(tile) => tile
		}
	}

is_square_alligned = |upper_left, dist| {
	if at_pos(upper_left) != Tree {
		return False
	}

	upper_right = { ..upper_left, x: upper_left.x + dist }
	if at_pos(upper_right) != Tree {
		return False
	}

	lower_left = { ..upper_left, y: upper_left.y + dist }
	lower_right = { x: upper_left.x + dist, y: upper_left.y + dist }

	at_pos(lower_left) == Tree and at_pos(lower_right) == Tree
}

get_squares_alligned_at = |pos| {
	var $count = 0
	for dist in 1..<width - pos.x {
		if is_square_alligned(pos, dist) {
			# dbg ("Found one at: x=${pos.x.to_str()} y=${pos.y.to_str()}, dist=${dist.to_str()}\n")
			$count = $count + 1
		}
	}

	$count
}

is_square_rotated = |upper_left, delta| {
	if at_pos(upper_left) != Tree {
		return False
	}

	upper_right = { x: upper_left.x + delta.x, y: upper_left.y + delta.y }
	if at_pos(upper_right) != Tree {
		return False
	}

	lower_left = { x: U64.minus_wrap(upper_left.x, delta.y), y: upper_left.y + delta.x }
	lower_right = { x: U64.minus_wrap(upper_right.x, delta.y), y: upper_right.y + delta.x }

	at_pos(lower_left) == Tree and at_pos(lower_right) == Tree
}

get_squares_rotated_at = |pos| {
	var $count = 0
	for delta_x in 1..<width - pos.x
		for delta_y in 1..<height - pos.y {
			if is_square_rotated(pos, { x: delta_x, y: delta_y }) {
				$count = $count + 1
			}
		}

	$count
}

solve = {
	$count_alligned : U64
	var $count_alligned = 0

	$count_rotated : U64
	var $count_rotated = 0

	for y in 0..<height
		for x in 0..<width {
			pos = { x: x, y: y }
			$count_alligned = $count_alligned + get_squares_alligned_at(pos)
			$count_rotated = $count_rotated + get_squares_rotated_at(pos)
		}

	($count_alligned, $count_rotated + $count_alligned)
}

main! = |_| {
	(part1, part2) = solve

	echo!("Part one: ${part1.to_str()}\n")
	echo!("Part two: ${part2.to_str()}\n")

	Ok({})
}
