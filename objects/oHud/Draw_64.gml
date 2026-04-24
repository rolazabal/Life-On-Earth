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
		// draw hp bar
		draw_text(clock_width, y1, hp_string);
		
		for (var i = 1; i <= global.data.Player.max_hp; i ++) {
			var img = 0;
			if (global.data.Player.hp < i) {
				img = 1;
			}
			draw_sprite(sHpBar, img, clock_width + hp_string_width + hp_bar_width * i, y1);
		}
		
		if (global.active_effect == noone) {
			exit;	
		}
		
		// draw effect
		var effect_string = effect_time_string((global.active_effect.paused) ? global.active_effect.store  : oGame.alarm[0]);
		
		draw_text(clock_width + hp_display_width, y1, effect_string);
		
		if (global.active_effect != noone) {
			draw_sprite(sEffects, global.active_effect.img, global.gWidth - height, 0);
		}
		break;
	case States.Tip:
		draw_text(clock_width, y1, text);
}