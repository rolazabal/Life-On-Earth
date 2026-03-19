// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

b_x1 = 0;
b_y1 = 54;
b_x2 = display_get_gui_width();
b_y2 = display_get_gui_height();

function initialize() {
	oPlayer.deactivate();
	active = true;
}