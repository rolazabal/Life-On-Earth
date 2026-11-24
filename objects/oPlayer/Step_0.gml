if (!active) {
	exit;	
}

// start heat effect
if (room == rDesert &&  alarm[Alarms.Heat.index] == -1 && is_hot) {
	alarm[Alarms.Heat.index] = Alarms.Heat.steps;
}

// hurt color effect
if (alarm[Alarms.Hurt.index] > -1) {
	image_blend = merge_color(c_white, c_red, alarm[Alarms.Hurt.index] / Alarms.Hurt.steps);
} else {
	image_blend = c_white;	
}

if (controllable) {	
	anim_state = AnimStates.IDLE;
	
	// movement
	if ((global.h_in != 0 || global.v_in != 0)) {
		spd = (global.b) ? Speeds.Run : Speeds.Walk;
		
		if (anim_state = AnimStates.ATTACK2) {
			spd *= SPECIAL_SPEED_BOOST;
		}
		
		dir = round(point_direction(0, 0, global.h_in, global.v_in));
		var dist = apply_spd(spd, dir);
		if (dist > 0) {
			anim_state = AnimStates.WALK;	
		}
	}
	
	// hacky
	if (alarm[Alarms.Attack2.index] > 0) {
		anim_state = AnimStates.ATTACK2;
		var cur_box = S_Hit[image_index];
		process_hits(cur_box);
		exit;	
	}
	
	// interactions
	var interacted = false;
	
	if (global.a_press) {
		b_x = x + 8 + (16 * sign(lengthdir_x(1, dir)));
		b_y = y + 16 + (16 * sign(lengthdir_y(1, dir)));
		
		var _list = ds_list_create();
		var _num = collision_rectangle_list(b_x, b_y, b_x + 16, b_y + 16, oCollisionBox, false, true, _list, false);
		for (var i = 0; i < _num; i ++) {
			var inst = _list[| i];
			if (inst.object_index == oSign || object_is_ancestor(inst.object_index, oSign) || inst.object_index == oDoor) {
				inst.talk();
				interacted = true;
			}
			if (inst.object_index == oChest || object_is_ancestor(inst.object_index, oChest)) {
				inst.open();
				interacted = true;
			}
		}
		
		ds_list_destroy(_list);
	}
	
	// attack
	if (!interacted && global.a_press && global.data.Progress.has_sword) {
		if (alarm[Alarms.Cooldown.index] > 0) {
			do_special_attack();
		} else {
			do_normal_attack();
		}
	}
	
	// menu
	if (global.start_press) {
		scene_generic(oSceneMenu);
	}
} else {
	if (alarm[Alarms.Knockback.index] > 0) {
		// apply kb
		apply_spd(kb_spd, kb_dir);
		exit;
	} 
	
	if (alarm[Alarms.Attack1.index] > 0) {
		process_hits(Hit);
	}		
}