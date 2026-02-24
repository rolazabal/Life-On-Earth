snap = 32;
buildable = false;
type = 0;

x_lim = 480;
y_lim = 672;

function initialize() {
	sprite_index = global.panel_types[type].sprite;
	buildable = !place_meeting(x, y, oCollisionBox);
}