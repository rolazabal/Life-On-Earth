draw_set_color(menu.accent_color);
draw_rectangle(x1, y1, x2, y1 + HEAD_HEIGHT, false);

draw_set_color(c_white);
draw_set_font(FNT_TITLE);

draw_text(x1, y1, STR_TITLE);