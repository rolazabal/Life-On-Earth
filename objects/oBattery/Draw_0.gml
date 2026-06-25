draw_set_color(c_black);

draw_rectangle(x1, y1, x2, y2, false);

draw_set_color(c_red);
draw_rectangle(x1, y1 + round(length * (1 - pct)), x2, y2, false);

event_inherited();

if (!global.debug) {
	exit;	
}

draw_set_color(c_white);
draw_set_font(fDebug);
var value = sign(global.Interface.Clock.net_minute_charge) * ((abs(global.Interface.Clock.net_minute_charge) * global.Interface.Clock.day_mins) / global.data.Cluster.battery.max_charge);
var value = sign(global.Interface.Clock.net_minute_charge) * ((abs(global.Interface.Clock.net_minute_charge) * global.Interface.Clock.day_mins) / global.data.Cluster.battery.max_charge);
draw_text(x, y, string(value) + " : " + string(global.Interface.Clock.net_minute_charge));