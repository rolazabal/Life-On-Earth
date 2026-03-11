if (hidden) {
	exit;	
}

draw_set_color(c_black);
draw_rectangle(0, y1, width, y1 + height, false);

var clock = global.Interface.Clock;
draw_set_color(c_white);
draw_set_font(fText);
draw_text(0, y1, clock.d_hour + ":" + clock.d_min + " " + clock.d_days[global.week_day] + ", Day " + string(global.data.Time.days_passed));

switch(state) {
	case States.Normal:
		var bar = sHpBar;
		var bar_width = sprite_get_width(bar);
		for (var i = 1; i <= global.data.Player.max_hp; i ++) {
			var img = 0;
			if (global.data.Player.hp < i) {
				img = 1;
			}
			draw_sprite(bar, img, clock_width + bar_width * i, y1);
		}
		draw_text(clock_width + bar_width * (global.data.Player.max_hp + 1), y1, "Timer: " + string(demo_timer));
		break;
	case States.Tip:
		draw_text(clock_width, y1, text);
}