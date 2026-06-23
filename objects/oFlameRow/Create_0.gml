width = sprite_get_width(sFlame);
height = sprite_get_height(sFlame);

n_flames = 0;
row_len = 3;
flame_delay = 15;

active = false;

img = 0;
img_spd = 3;

invert = false;

function open() {
	active = true;
	n_flames = 0;
	img = 0;
	alarm[0] = flame_delay;
	alarm[1] = img_spd;
}

function close() {
	active = false;
	alarm[0] = flame_delay;
}