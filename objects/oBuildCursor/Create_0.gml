snap = 32;
buildable = false;
//type = 0;

x1 = 64;
y1 = 64;

x_lim = 416;
y_lim = 576;

img = 0;

held = false;
Keys = {
	Up: 0,
	Down: 1,
	Left: 2,
	Right: 3
};
check_key = noone;

held_initial_steps = 30;
held_steps = 5;

function initialize(type, _img) {
	sprite_index = global.panel_types[type].sprite;
	img = _img;
	collision_check();
}

function collision_check() {
	buildable = (collision_rectangle(x, y, x + 64, y + 64, oCollisionBox, false, false) == noone);
}

function move(isHoriz) {
	if (isHoriz) {
		x += (held) ? global.h_in * snap : (global.right_press - global.left_press) * snap;
		x = clamp(x, x1, x_lim);
	} else {
		y += (held) ? global.v_in * snap : (global.down_press - global.up_press) * snap;
		y = clamp(y, y1, y_lim);
	}
	collision_check();	
}