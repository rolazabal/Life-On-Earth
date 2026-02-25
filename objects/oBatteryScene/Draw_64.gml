if (!active) {
	exit;	
}

draw_set_color(c_black);
draw_rectangle(b_x1, b_y1, b_x2, b_y2, false);
draw_set_color(c_white);
draw_set_font(fText);
draw_text(b_x1, b_y1, string((global.data.Cluster.battery.charge/global.data.Cluster.battery.max_charge) * 100) + " percent charged");
//draw_text(0, 126 + 32, string(global.data.Cluster.condition));

if (oClock.net_minute_charge >= 0) {
	draw_text(b_x1, b_y1 + 40, "discharge time: ???");
} else {
	var left = round(global.data.Cluster.battery.charge / abs(oClock.net_minute_charge));
	var h_comp = floor(left / 60);
	var m_comp = left - h_comp * 60;
	var d_comp = floor(h_comp / 24);
	h_comp = h_comp - d_comp * 24;
	draw_text(b_x1, b_y1 + 40, "discharge time: " + string(d_comp) + " days, " + string(h_comp) + " hours, " + string(m_comp) + " minutes");
}
draw_text(b_x1, b_y1 + 40 * 2, "A: close");