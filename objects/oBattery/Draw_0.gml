draw_set_color(c_black);

draw_rectangle(x1, y1, x2, y2, false);

draw_set_color(c_red);
draw_rectangle(x1, y1 + round(length * (1 - pct)), x2, y2, false);

event_inherited();