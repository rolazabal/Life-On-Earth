draw_set_color(c_blue);
draw_rectangle(x1, y1, x2, y2, false);

draw_set_color(c_black);
draw_set_font(fText);

draw_text(x1, y1, title);

scr_draw_cost(x1, y1 * 2, global.data.Resources, fText);
/*
draw_text(x1, y1 + height * 1, "Rock x" + string(global.data.Resources.rock));
draw_text(x1, y1 + height * 2, "Metal x" + string(global.data.Resources.metal));
draw_text(x1, y1 + height * 3, "Plastic x" + string(global.data.Resources.plastic));
*/