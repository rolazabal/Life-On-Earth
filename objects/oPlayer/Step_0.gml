if (active) {
	
	if (controllable) {
	
		anim_state = AnimStates.IDLE;	
	
		// movement
		if ((global.h_in != 0 || global.v_in != 0)) {
			spd = (global.b) ? Speeds.Run : Speeds.Walk;
			dir = point_direction(0, 0, global.h_in, global.v_in);
			var dist = apply_spd(spd, dir);
			if (dist > 0) {
				anim_state = AnimStates.WALK;	
			}
		}

		// interactions
		b_x = x + 8 + (16 * sign(lengthdir_x(1, dir)));
		b_y = y + 16 + (16 * sign(lengthdir_y(1, dir)));
		if (global.y_press) {
		
			var inst = collision_rectangle(b_x, b_y, b_x + 16, b_y + 16, oRockBreakable, false, true);
			if (inst != noone) {
				inst.hit();
			}
		
			if (alarm[2] > 0) {
				do_special_attack();
			} else {
				do_normal_attack();
			}
		}
	
		// interactions
		if (global.a_press) {
			var inst = collision_rectangle(b_x, b_y, b_x + 16, b_y + 16, oCollisionBox, false, true);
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
	
		// menu
		if (global.start_press) {
			ds_priority_add(global.cutscene_queue, oMenuScene, PRIORITY.HIGH);
		}
	
		// knockback test
		if (global.x_press) {
			knockback(85, global.Directions.S);	
		}
	
	} else {
		
		if (alarm[3] > 0) {
			// apply kb
			apply_spd(kb_spd, kb_dir);
			anim_state = AnimStates.HURT;
		}
		
	}
	
}