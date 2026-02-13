overlay = {
	_id: -1,
	s_id: 0,
	_x: 0,
	_y: 0,
	alpha: 0
}

overlays = [];
screen_alpha = 1;
effect_time = -1;
seq = 0;
fade_color = c_white;

function new_overlay(index, sprite_id, x_pos, y_pos, alpha) {
	overlay._id = index;
	overlay.s_id = sprite_id;
	overlay._x = x_pos;
	overlay._y = y_pos;
	overlay.alpha = alpha;
	array_push(overlays, overlay);
	return array_length(overlays) - 1;
}

function set_fade_color(c) {
	fade_color = c_white;	
}

function fade_out(steps) {
	if (steps == 0) {
		screen_alpha = 0;
		return;
	}
	effect_time = steps;
	alarm[0] = effect_time;
}

function fade_in(steps) {
	if (steps == 0) {
		screen_alpha = 1;
		return;
	}
	effect_time = steps;
	alarm[1] = effect_time;
}

function fade_reset() {
	effect_time = -1;
	set_fade_color(c_white);
}

function end_cutscene() {
	global.active_cutscene = noone;
	instance_destroy();	
}