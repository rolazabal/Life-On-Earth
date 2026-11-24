draw_set_color(c_dkgrey);
draw_rectangle(x1, y1, x2, y1 + TITLE_HEIGHT, false);

draw_set_color(c_white);
draw_set_font(FNT_TITLE);

draw_text(x1, y1, STR_TITLE);
var draw_y = y1 + TITLE_HEIGHT;

var draw_x = x2 - cost_box_width;
//draw_set_color(c_navy);
//draw_rectangle(draw_x, y1, x2, y2, false);
draw_sprite_ext(sNine, 0, draw_x, draw_y, (x2 - draw_x) / 64, (t_box_y - draw_y) / 64, 0, c_white, 1);

scr_draw_cost(draw_x + SPACING, draw_y, global.data.Resources, fText, "Resources");

draw_sprite_ext(sNine, 0, draw_x, t_box_y, (x2 - draw_x) / 64, (y2 - t_box_y) / 64, 0, c_white, 1);

draw_set_font(fText);
draw_set_color(c_white);
draw_text(draw_x + 32 + SPACING, t_box_y, " < x" + string(number) + " >");

var text = "Cost";

if (sale) {
	text = "SALE!";
}

scr_draw_cost(draw_x + SPACING, t_box_y, selected_cost, fText, text);