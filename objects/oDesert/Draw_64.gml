if (!global.debug || room != rDesert) {
	exit;
}

draw_set_color(c_green);

var spacing = 10;

for (var i = 0; i < DEBUG_NUMBER; i ++) {
	draw_text(0 + i * spacing, 40, string(debug_states[i]));	
}