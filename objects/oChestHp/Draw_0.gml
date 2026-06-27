draw_self();

if (!global.debug) {
	exit;	
}

draw_set_colour(c_white);
draw_set_font(fDebug);
draw_text(x, y - 32, string(struct_index) + ", " + string(state_index));