draw_set_color(c_black);
draw_rectangle(x + 32 + 4, y + 32 + 4, x + 64 - 4, y + 64 - 4, false);

draw_set_color(c_red);
draw_rectangle(x + 32 + 4, y + 32 + 4 + round(32 * (1 - pct)), x + 64 - 4, y + 64 - 4, false);

event_inherited();