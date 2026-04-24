var draw_x = x2 - cost_box_width;
draw_set_color(c_navy);
draw_rectangle(draw_x, y1, x2, y2, false);

scr_draw_cost(draw_x, y1, global.data.Resources, fText, "Resources");

if (c_box.cursor != 0) {
	var cost = stock[c_box.cursor - 1].cost;
	scr_draw_cost(draw_x, t_box_y, cost, fText, "Cost");
} else {
	draw_set_color(c_black);
	draw_rectangle(x1, t_box_y, x2 - cost_box_width, y2, false);
}