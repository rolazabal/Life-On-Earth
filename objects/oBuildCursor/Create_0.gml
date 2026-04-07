snap = 32;
buildable = false;
//type = 0;

x1 = 64;
y1 = x1;

x_lim = 416;
y_lim = 576;

img = 0;

function initialize(type, _img) {
	sprite_index = global.panel_types[type].sprite;
	img = _img;
	buildable = !place_meeting(x, y, oCollisionBox);
}