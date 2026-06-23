priority = PRIORITY.LOW;

active = false;

overlay = {
	spr_id: -1,
	img: 0,
	_x: 0,
	_y: 0,
	scale: 1,
	alpha: 0
}

overlays = [];
screen_alpha = 1;
effect_time = -1;
seq = 0;
fade_color = c_white;

function new_overlay(sprite_id, image, x_pos, y_pos, scale, alpha) {
	var overlay = {
		spr_id: sprite_id,
		img: image,
		_x: x_pos,
		_y: y_pos,
		scale: scale,
		alpha: alpha,
	};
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

function initialize() {
	active = true;	
}

function deac(arr) {
	var len = array_length(arr);
	for (var i = 0; i < len; i ++) {
		with(arr[i]) {
			deactivate();	
		}
	}
}

function reac(arr) {
	var len = array_length(arr);
	for (var i = 0; i < len; i ++) {
		with(arr[i]) {
			activate();	
		}
	}
}