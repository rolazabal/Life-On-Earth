if (hidden) {
	exit;	
}

if (opaque) {
	draw_set_color(c_black);
	draw_rectangle(0, y1, width, y1 + height, false);
}

var clock = global.Interface.Clock;
draw_set_color(c_white);
draw_set_font(fText);

draw_set_halign(fa_right);

var clock_string = "Day " + string(global.data.Time.days_passed) + ", " + clock.d_days[global.week_day] + " " + clock.d_hour + ":" + clock.d_min;
draw_text(global.GUI_WIDTH - SPACING, y1, clock_string);

draw_set_halign(fa_left);

//var clock_width = string_length(clock_string);

switch(state) {
	case States.Normal:
		// draw hp bar
		if (health_warn) {
			draw_set_color(health_color);		
		}
		
		draw_text(SPACING, y1, hp_string);
		
		var hp_string_width = SPACING + string_width(hp_string);
		
		for (var i = 0; i < global.data.Player.max_hp; i ++) {
			var img = 0;
			if (global.data.Player.hp <= i) {
				img = 1;
			}
			draw_sprite(sHpBar, img, hp_string_width + hp_bar_width * i, y1);
		}
		
		if (global.active_effect == noone) {
			exit;	
		}
		
		draw_set_color(c_white);
		
		// draw effect
		var effect_string = effect_time_string((global.active_effect.paused) ? global.active_effect.store : oGame.alarm[0]);
		var e_width = string_width(effect_string);
		
		draw_text(hp_string_width + hp_bar_width * global.data.Player.max_hp + height, y1, effect_string);
		
		if (global.active_effect != noone) {
			draw_sprite(sEffects, global.active_effect.img, hp_string_width + hp_bar_width * global.data.Player.max_hp, y1);
		}
		break;
	case States.Tip:
		draw_text(0, y1, text);
		break;
}