snap = 32;
buildable = false;
//type = 0;

x1 = 64;
y1 = 64;

x_lim = 416;
y_lim = 576;

img = 0;

function initialize(type, _img) {
	sprite_index = global.panel_types[type].sprite;
	img = _img;
	collision_check();
}

function collision_check() {
	buildable = (collision_rectangle(x, y, x + 64, y + 64, oCollisionBox, false, false) == noone);
}