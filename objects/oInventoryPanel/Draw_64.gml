draw_set_color(oMenu.accent_color);
draw_rectangle(x1, y1, x2, y1 * 2, false);

draw_set_color(c_white);
draw_set_font(FNT_TITLE);

draw_text(x1, y1, STR_TITLE);

draw_set_color(c_black);
draw_rectangle(x1, t_box_y, x2, y2, false);