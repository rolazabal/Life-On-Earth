draw_set_color(c_black);

var length = 32;
var margin = 4;

var x1 = x + 32 + margin;
var y1 = y + 32 + margin;
var x2 = x1 + length - margin * 2;
var y2 = y1 + length - margin * 2;

draw_rectangle(x1, y1, x2, y2, false);

draw_set_color(c_red);
draw_rectangle(x1, y1 + round((length - margin * 2) * (1 - pct)), x2, y2, false);

event_inherited();