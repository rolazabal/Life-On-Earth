draw_set_color(c_purple);
draw_rectangle(x1, y1, x2, y1 + 64, false);

draw_set_color(c_black);
draw_set_font(fText);

draw_text(x1, y1, title);

draw_rectangle(x1, t_box_y, x2, y2, false);