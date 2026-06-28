if (held == 0 && global.h_in < 0) {
	number -= 1;
	number = clamp(number, n_range[0], n_range[1]);
	alarm[0] = global.held_steps;
	update_cost();
} else if (held == 1 && global.h_in > 0) {
	number += 1;
	number = clamp(number, n_range[0], n_range[1]);
	alarm[0] = global.held_steps;
	update_cost();
}