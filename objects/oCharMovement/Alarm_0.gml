move_char(point_direction(0, 0, round(random_range(-1, 1)), round(random_range(-1, 1))),
	patt.spd, round(random_range(patt.d_range[0], patt.d_range[1]))
);

alarm[0] = round(random_range(patt.t_range[0] * 60, patt.t_range[1] * 60));