import "input.txt" as input_str : Str

input =
	input_str
		|> Str.split_on("\n")
		|> List.map_try(I64.from_str)
		|> Try.catch(
			|_| crash ("Failed to parse input!"),
			|x| x,
		)

solve = {
	var $dict = Dict.empty()

	for item in input {
		$dict = $dict.insert(item, ($dict.get(item) ?? 0) + 1.I64)
	}

	sorted_ids =
		$dict
			|> Dict.to_list
			|> List.sort_by(|(_, count)| count)
			|> List.map(|(id, _)| id)

	part_one =
		sorted_ids
			.take_last(3)
			|> List.fold(1, I64.times)

	part_two =
		sorted_ids
			|> List.take_first(3)
			|> List.fold(1, I64.times)

	(part_one, part_two)
}

main! = |_args| {
	(part_one, part_two) = solve
	echo!("Part One: ${part_one.to_str()}\n")
	echo!("Part Two: ${part_two.to_str()}\n")
	Ok({})
}
