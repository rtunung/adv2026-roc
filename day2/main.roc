
import "input.txt" as input_str : Str

program : List(I64)
program =
	input_str
		|> Str.to_utf8
		|> List.map(
			|char|
				match char {
					'r' => 1
					'o' => 2
					'y' => 3
					'g' => 4
					'b' => 5
					'v' => 6
					_ => crash ("Failed parsing input")
				},
		)

step = |(current, total_distance), waypoint| {
	dist_raw = (((waypoint - current) % 6) + 6) % 6
	step_dist = if (dist_raw == 0) 6 else dist_raw
	(waypoint, total_distance + step_dist)
}

part_two_program = {
	var $counts = Dict.empty()

	for item in program {
		$counts = $counts.insert(item, ($counts.get(item) ?? 0) + 1)
	}

	get_waypoints = |id| List.repeat(id, $counts.get(id) ?? 0)

	[]
		|> List.concat(get_waypoints(1))
		|> List.concat(get_waypoints(6))
		|> List.concat(get_waypoints(5))
		|> List.concat(get_waypoints(4))
		|> List.concat(get_waypoints(3))
		|> List.concat(get_waypoints(2))
}

solve = {
	get_distance = |prog| (prog |> List.fold((1, 0), step)).1

	(get_distance(program), get_distance(part_two_program))
}

main! = |_| {
	(part1, part2) = solve
	echo!("Part 1: ${part1.to_str()}\n")
	echo!("Part 2: ${part2.to_str()}\n")
	Ok({})
}
