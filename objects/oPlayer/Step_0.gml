if (!active) {
	exit;	
}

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
	
	// hacky
	if (alarm[Alarms.Attack2.index] > 0) {
		anim_state = AnimStates.ATTACK2;
		var cur_box = S_Hit[image_index];
		var _list = ds_list_create();
		var _x = x + cur_box.x_off;
		var _y = y + cur_box.y_off;
		var _num = collision_rectangle_list(_x, _y, _x + cur_box.width, _y + cur_box.height, oCollisionBox, false, true, _list, false);
		for (var i = 0; i < _num; i ++) {
			var inst = _list[| i];
			switch(inst.object_index) {
				case oResource:
					inst.hit();
					break;
				case oEnemy:
					inst.knockback(5, dir);
					break;
			}
		}
		exit;	
	}

	// attack
	if (global.y_press) {
		if (alarm[Alarms.Cooldown.index] > 0) {
			do_special_attack();
		} else {
			do_normal_attack();
		}
	}
	
	// interactions
	b_x = x + 8 + (16 * sign(lengthdir_x(1, dir)));
	b_y = y + 16 + (16 * sign(lengthdir_y(1, dir)));
	if (global.a_press) {
		var inst = collision_rectangle(b_x, b_y, b_x + 16, b_y + 16, oCollisionBox, false, true);
		if (inst != noone) {
			switch (inst.object_index) {
				case oBot:
					inst.dir = point_direction(0, 0, -lengthdir_x(1, dir), -lengthdir_y(1, dir));
				case oBatterySign:
				case oDoor:
				case oSign:
				case oTomb:
					inst.talk();
					break;
				case oSolarPanel:
					inst.repair();
					break;
				case oChest:
				case oTreasureChest:
					inst.open();
					break;
			}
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
		var _list = ds_list_create();
		var _x = x + Hit.x_off;
		var _y = y + Hit.y_off;
		var _num = collision_rectangle_list(_x, _y, _x + Hit.width, _y + Hit.height, oCollisionBox, false, true, _list, false);
		for (var i = 0; i < _num; i ++) {
			var inst = _list[| i];
			switch(inst.object_index) {
				case oResource:
					inst.hit();
					break;
				case oEnemy:
					inst.knockback(5, dir);
					break;
			}
		}
	}
			
}