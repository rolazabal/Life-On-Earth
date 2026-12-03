if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time < 0) {
			// hide bots
			global.Interface.Bots.hide();
			// move player
			oPlayer.x = PLAYER_X;
			oPlayer.y = PLAYER_Y;
			oPlayer.dir = global.Directions.N;
			global.Interface.Camera.find_target();
			// spawn bot dummies
			for (var i = 0; i < bot_len; i ++) {
				var inst = instance_create_layer(x_pos[i], BOT_Y + round(random_range(-16, 16)), "Instances", oCharMovement);
				inst.become(bots[i]);
				//inst.bot = scr_find_bot(bots[i]);
				//inst.deactivate();
				inst.dir = global.Directions.S;
				array_push(dummies, inst);
			}
			seq ++;
		}
		break;
	case 1:
		fade_in(fade_steps);
		seq ++;
		break;
	case 2:
		if (effect_time < 0) {
			seq ++;
		}
		break;
	case 3:
		if (!instance_exists(d_box)) {
			if (bot_index >= bot_len) {
				fade_out(fade_steps);
				seq ++;
				exit;
			}
			
			var diag = dialogue[round(random_range(0, diag_len - 1))];
			
			var len = array_length(diag);
			
			var copy = [];
			
			for (var i = 0; i < len; i ++) {
				var cur = [];
				
				array_copy(cur, 0, diag[i], 0, array_length(diag[i]));
				
				cur[0] = string_replace_all(diag[i][0], "#", bots[bot_index]);
				
				array_push(copy, cur);
			}
			
			d_box = scr_dialogue(copy, false);
			
			repeat(round(random_range(1, 2))) {
				dummies[bot_index].hop();
			}
			
			bot_index ++;
		}
		break;
	case 4:
		if (effect_time < 0) {
			// despawn dummies
			for (var i = 0; i < bot_len; i ++) {
				instance_destroy(dummies[i]);	
			}
			// show bots
			global.Interface.Bots.show();
			fade_in(fade_steps);
			seq ++;
		}
		break;
	case 5:
		if (effect_time < 0) {
			oPlayer.activate();
			end_cutscene();
		}
		break;
}