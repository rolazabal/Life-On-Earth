event_inherited();

draw_set_color(c_white);
draw_set_font(fText);

switch(state) {
	case States.game:
		// draw button gui
		for (var i = 0; i < b_len; i++) {
			var cur = buttons[i];
			
			var pressed = global[$ cur.key_held];
	
			draw_sprite(sButton, pressed, draw_x + cur._x, draw_y + cur._y);
			
			if (pressed) {
				draw_set_color(c_grey);	
			} else {
				draw_set_color(c_white);	
			}
			
			draw_text(draw_x + cur._x - 8, draw_y + cur._y - 8 - ((pressed) ? 2 : 0), cur.text);
		}

		// draw button ring
		if (track_pos != -1 && !was_hit && track_pos < level.track_len) {
			var pct = clamp(alarm[alarm_index] - ring_step_offset, 0, level.track[track_pos].steps) / (level.track[track_pos].steps - ring_step_offset);
			var butt = buttons[level.track[track_pos].index];

			draw_sprite_ext(sButtonRing, 0, draw_x + butt._x, draw_y + butt._y, 1 + pct, 1 + pct, 0, c_yellow, 1);
		}
		
		// draw progress bar
		if (level == noone) {
			exit;	
		}
		
		var pct = (level.total_time - alarm[3]) / level.total_time;
		
		draw_set_color(P_BAR_COLOR);
		draw_rectangle(0, global.GUI_HEIGHT - P_BAR_HEIGHT, global.GUI_WIDTH * pct, global.GUI_HEIGHT, false);
		
		pct = round((points / (level.track_len * Awards.perfect.amt)) * 100);
		
		draw_set_color(c_black);
		draw_set_font(fText);
		draw_set_halign(fa_center);
		draw_text(global.GUI_WIDTH / 2, global.GUI_HEIGHT - P_BAR_HEIGHT, string(pct) + "%");
		
		draw_set_halign(fa_left);
		
		// draw messages
		var m_len = array_length(messages);
		draw_set_font(fMsgText);
		for (var i = 0; i < m_len; i ++) {
			var m = messages[i];
	
			draw_set_color(m.color);
			draw_text(m._x, m._y, m.text);
		}
		break;
	case States.done:
		var pct = points / (level.track_len * Awards.perfect.amt);
	
		draw_text(draw_x, draw_y, string(pct * 100) + "%");
		break;
}