if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time == -1) {
			// hide bots
			global.Interface.Bots.hide();
			// move player
			oPlayer.x = 272;
			oPlayer.y = 880;
			oPlayer.dir = global.Directions.N;
			global.Interface.Camera.find_target();
			// spawn bot dummies
			for (var i = 0; i < bot_len; i ++) {
				var inst = instance_create_layer(x_pos[i], 805 + round(random_range(-16, 16)), "Instances", oBot);
				inst.bot = scr_find_bot(bots[i]);
				inst.deactivate();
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
		if (effect_time == -1) {
			var dialogue = [];
			for (var i = 0; i < bot_len; i ++) {
				var line = "Hi!^ I am " + bots[i] + ",^ nice to meet you!";
				array_push(dialogue, [line, 2, 0]);
			}
			d_box = scr_dialogue(dialogue, false);
			seq ++;
		}
		break;
	case 3:
		if (!instance_exists(d_box)) {
			fade_out(fade_steps);
			seq ++;	
		}
		break;
	case 4:
		if (effect_time == -1) {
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
		if (effect_time == -1) {
			oPlayer.activate();
			end_cutscene();
		}
		break;
}