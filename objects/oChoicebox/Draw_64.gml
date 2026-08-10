//draw_set_color(c_black);
//draw_rectangle(x1, y1, x2, y2, false);

draw_sprite_ext(sNine, 0, x1, y1, (x2 - x1) / 64, (y2 - y1) / 64, 0, c_white, 1);

draw_set_font(font);
draw_set_color(color);

var draw_y = y1;
var i = draw_i;
while (i < len && i < draw_i + line_no) {
	draw_text(x1 + cursor_width, draw_y, choices[i]);
	draw_y += line_height;
	i ++;
}

if (active && len > 0) {
	// relative cursor
	var rel_c = cursor - draw_i;
	draw_sprite(spr_cursor, 0, x1, y1 + rel_c * line_height);
}

if (draw_i != 0) {
	var mid = x1 + ((x2 - x1) / 2);
	draw_sprite(sArrow, 0, mid, y1 + sprite_get_height(sArrow));
}

if (draw_i + line_no < len) {
	var mid = x1 + ((x2 - x1) / 2);
	draw_sprite(sArrow, 1, mid, y2 - sprite_get_height(sArrow));
}

if (!global.debug) {
	exit;	
}

draw_set_color(c_red);
draw_text(x1, y1, string(held_ctr));