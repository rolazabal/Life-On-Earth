if (!global.debug) {
	exit;	
}

draw_set_color(c_green);
draw_set_font(fDebug);

for (var i = 0; i < array_length(bots); i ++) {
	draw_text(0, 20 + 20 * i, bots[i].name);	
}