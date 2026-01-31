update_target();

move_char(point_direction(x, y, t_x, t_y),
	patt.spd, round(random_range(patt.d_range[0], patt.d_range[1]))
);

alarm[0] = round(random_range(patt.t_range[0] * 60, patt.t_range[1] * 60));