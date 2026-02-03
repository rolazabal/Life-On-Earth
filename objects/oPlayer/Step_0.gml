if (active) {
if (control) {
	h_input =  global.h_in;
	v_input = global.v_in;
	run = global.b;
	check = global.a_press;
	action = global.y_press;

	if ((h_input != 0 || v_input != 0)) {
		spd = (run == 1) ? Speeds.Run : Speeds.Walk;
		dir = point_direction(0, 0, h_input, v_input);
		apply_spd(spd, dir);
	}

	// interactions
	b_x = x + 8 + (16 * sign(lengthdir_x(1, dir)));
	b_y = y + 16 + (16 * sign(lengthdir_y(1, dir)));
	
	if (action && alarm[0] == -1 && alarm[3] == -1) {
		if (alarm[2] != -1) {
			alarm[3] = 24;
			deactivate();
		} else {
		scr_play_sfx(sfxSlash);
		inst = collision_rectangle(b_x, b_y, b_x + 16, b_y + 16, oRockBreakable, false, true);
		if (inst != noone) {
			inst.hit();
		}
		alarm[0] = attack_steps;
		deactivate();
		}
	}

	if (check) {
		inst = collision_rectangle(b_x, b_y, b_x + 16, b_y + 16, oCollisionBox, false, true);
		if (inst != noone) {
			switch (inst.object_index) {
				case oBot:
				case oCharMovement:
					global.target_npc = inst;
					inst.dir = point_direction(0, 0, -lengthdir_x(1, dir), -lengthdir_y(1, dir));
					scr_dialogue(inst.dialogue);
					break;
				case oBatterySign:
				case oSign:
					inst.talk();
					break;
				case oSolarPanel:
					inst.repair();
					break;
			}
		}
	}
	
	if (global.start_press) {
		ds_priority_add(global.cutscene_queue, oMenuScene, PRIORITY.HIGH);
	}
	
	if (global.x_press) {
		knockback(85, Directions.S);	
	}
} else {
	if (alarm[1] > 0) {
		// apply kb
		apply_spd(kb_spd, kb_dir);
	}
}
}