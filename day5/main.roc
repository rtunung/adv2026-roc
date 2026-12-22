

# ------------- Buttons ---------------------------

make_times_btn = |n| {
	|x| x * n
}

make_div_btn = |n| {
	|x| x / n
}

make_nbr_btn = |n| {
	|x| {
		if x == 0 {
			n
		} else {
			x * 10 + n
		}
	}
}

make_to_btn = |n, m| {
	|x| {
		if n == 0 and x == 0 {
			return m
		}

		var $digit_list = []
		var $input = x

		while $input > 0 {
			digit = $input % 10

			if digit == n {
				$digit_list = $digit_list.prepend(m)
			} else {
				$digit_list = $digit_list.prepend(digit)
			}

			$input = $input / 10
		}

		$digit_list.fold(0, |current, digit| current * 10 + digit)
	}
}

bksp_btn = |x| {
	x / 10
}

oct_btn = |x| {
	var $digit_list = []
	var $input = x

	while $input > 0 {
		digit = $input % 8

		$digit_list = $digit_list.prepend(digit)

		$input = $input / 8
	}

	$digit_list.fold(0, |current, digit| current * 10 + digit)
}

# Quick tests
expect oct_btn(123.U64) == 173
expect oct_btn(173.U64) == 255

expect bksp_btn(26.U64) == 2
expect bksp_btn(2.U64) == 0
expect bksp_btn(0.U64) == 0

one_to_eight_btn = make_to_btn(1.U64, 8.U64)

zero_to_eight_btn = make_to_btn(0.U64, 8.U64)
expect one_to_eight_btn(101) == 808
expect zero_to_eight_btn(0) == 8
expect one_to_eight_btn(201) == 208

# My buttons: Hardcoded - to lazy to parse them!
my_buttons = [make_times_btn(9.U64), bksp_btn, make_to_btn(1, 9), make_nbr_btn(9), make_to_btn(0, 6), make_times_btn(8), make_nbr_btn(2), make_div_btn(3), oct_btn]

test_buttons = [make_nbr_btn(9.U64), make_times_btn(9), make_div_btn(2), make_to_btn(1, 9), oct_btn, bksp_btn]

all_buttons = my_buttons

# ---------------------- Solving the Challenge --------------------------------------------------

apply_button = |btn, nbr| {
	result = btn(nbr)
	if (result > 9999)
		nbr
	else
		result
}

apply_buttons = |number| {
	all_buttons
		.map(|btn| apply_button(btn, number))
		|> Set.from_list
}

expand = |numbers| {
	numbers
		|> Set.join_map(apply_buttons)
}

iterate_until_no_new_nbrs = {
	var $current_nbrs = Set.from_list([0])

	var $num_new_nbrs = 1

	while $num_new_nbrs > 0 {
		new_nbrs = expand($current_nbrs)

		$num_new_nbrs = new_nbrs.len() - $current_nbrs.len()
		$current_nbrs = new_nbrs
	}

	$current_nbrs
}

solve = {
	zero = Set.from_list([0.U64])
	one = expand(zero)
	two = expand(one)
	three = expand(two)

	at_max_three = zero
		.union(one)
		.union(two)
		.union(three)

	part1 = at_max_three.fold(0, U64.plus)

	part2 = iterate_until_no_new_nbrs.fold(0, U64.plus)

	(part1, part2)
}

main! = |_| {
	(part1, part2) = solve
	echo!("Part 1: ${part1.to_str()}\n")
	echo!("Part 2: ${part2.to_str()}\n")
	Ok({})
}
