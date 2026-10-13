if (!global.debug || room != rDesert) {
	exit;
}

draw_set_color(c_green);
draw_set_font(fSmallText);

var spacing = 10;

for (var i = 0; i < DEBUG_NUMBER; i ++) {
	draw_text(0 + i * spacing, 40, string(debug_states[i]));	
}

var t_len = array_length(treasures);

for (var i = 0; i < t_len; i ++) {
	draw_text(0, 60 + i * spacing, string(treasures[i]));	
}