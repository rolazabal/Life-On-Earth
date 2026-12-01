if (global.debug) {
	draw_set_font(fText);
	
	draw_text(0, 20, "stage: " + string(global.demo_stage) + ", alarm: " + string(alarm[1]));
}

/*
if (room == rTitle) {
	exit;	
}

draw_set_font(fText);
draw_text(200, 200, string(alarm[0]));

if (global.active_effect != noone) {
	draw_text(200 + 32, 200, string(global.active_effect.paused) +" : "+ string(global.active_effect.store));	
}


hud_x1 = 0;
hud_y1 = 0;
hud_x2 = display_get_gui_width();
hud_y2 = 52;

draw_set_color(c_black);
draw_rectangle(hud_x1, hud_y1, hud_x2, hud_y2, false);

draw_set_color(c_white);
draw_text(0, 0, oClock.d_hour + ":" + oClock.d_min + " " + oClock.d_days[global.week_day] + ", Day " + string(global.data.Time.days_passed));

hud_hp_x = display_get_gui_width() / 2;
for (i = 0; i < global.data.Player.max_hp; i ++) {
	img = 0;
	if (i >= global.data.Player.hp) {
		img = 1;
	}
	draw_sprite(sHpBar, img, hud_hp_x + 32 * i, 0);
}


draw_set_color(c_red);
*/
//draw_text(0, 126, string_format(date_current_datetime(), 8, 6));
//draw_text(0, 126 + 32, string(global.data.Cluster.condition));
//draw_text(0, 80, string_format(oClock.ts, 8, 6));
/*
if (oClock.net_minute_charge >= 0) {
	draw_text(0, 200, "discharge time: ???");
} else {
	left = round(global.data.Cluster.battery.charge / abs(oClock.net_minute_charge));
	h_comp = floor(left / 60);
	m_comp = left - h_comp * 60;
	d_comp = floor(h_comp / 24);
	h_comp = h_comp - d_comp * 24;
	draw_text(0, 158, "discharge time: " + string(d_comp) + " days, " + string(h_comp) + " hours, " + string(m_comp) + " minutes");
}
/*
_len = array_length(global.data.Cluster.bots);
for (i = 0; i < _len; i ++) {
	draw_text(0, 126 + 32 + 32 * i + 1, string(global.data.Cluster.bots[i].active));	
}
*/