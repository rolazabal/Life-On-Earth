var draw_x = x2 - cost_box_width;
draw_set_color(c_navy);
draw_rectangle(draw_x, y1, x2, y2, false);

scr_draw_cost(draw_x, y1, global.data.Resources, fText, "Resources");

draw_set_font(fText);
draw_set_color(c_white);
draw_text(draw_x + 32, t_box_y, "x < " + string(number) + " >");

var cost = get_number_cost(stock[c_box.cursor].cost);
scr_draw_cost(draw_x, t_box_y, cost, fText, "Cost");