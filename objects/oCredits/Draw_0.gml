if (!march) {
	exit;
}

draw_set_color(c_white);
draw_set_halign(fa_middle);
draw_set_valign(fa_center);

var space_mult = 3;
var r_y = 0;

draw_set_font(fTitle);
draw_text(draw_x, draw_y + r_y, TITLE_STR);

for (var i = 0; i < c_len; i ++) {
	var cur = credits[i];
		
	draw_set_font(heading_font);
	r_y += string_height("A") * space_mult;
	draw_text(draw_x, draw_y + r_y, cur.heading);
	r_y += string_height("A") + string_height("A") * (i == 0);
	
	draw_set_font(reg_font);
	var n_len = array_length(cur.names);
	for (var j = 0; j < n_len; j ++) {
		draw_text(draw_x, draw_y + r_y, cur.names[j]);
		r_y += string_height("A");
	}
}

draw_set_font(fTitle);
draw_text(draw_x, draw_y + r_y, END_STR);
r_y += string_height("A") * space_mult;

if (-draw_y > r_y + padding) {
	// end of crawl
	game_restart();
}