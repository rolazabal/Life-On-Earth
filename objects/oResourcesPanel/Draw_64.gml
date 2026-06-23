draw_set_color(oMenu.accent_color);
draw_rectangle(x1, y1, x2, y2, false);

draw_set_color(c_white);
draw_set_font(fText);

draw_text(x1, y1, title);

scr_draw_cost(x1, y1 * 2, global.data.Resources, fText, "");