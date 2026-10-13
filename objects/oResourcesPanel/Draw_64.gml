draw_set_color(oMenu.accent_color);
draw_rectangle(x1, y1, x2, y1 * 2, false);

draw_set_color(c_white);
draw_set_font(FNT_TITLE);

draw_text(x1, y1, STR_TITLE);

draw_sprite_ext(sNine, 0, x1, y1 * 2, (x2 - x1) / 64, (y2 - y1 * 2) / 64, 0, c_white, 1);

scr_draw_cost(x1 + SPACING, y1 * 2 + SPACING, global.data.Resources, fText, "");