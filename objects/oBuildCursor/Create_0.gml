snap = 32;
buildable = false;
//type = 0;

x_lim = 480;
y_lim = 672;

img = 0;

function initialize(type, _img) {
	sprite_index = global.panel_types[type].sprite;
	img = _img;
	buildable = !place_meeting(x, y, oCollisionBox);
}