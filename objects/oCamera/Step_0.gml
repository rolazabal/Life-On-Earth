update_pos();

// culling
if (culling) {
	var l_id = layer_get_id("Instances");
	instance_deactivate_layer(l_id);
	
	var camera = view_camera[0];
	var c_x = camera_get_view_x(camera) - CULL_MARGIN;
	var c_y = camera_get_view_y(camera) - CULL_MARGIN;
	
	instance_activate_region(c_x, c_y, CULL_WIDTH, CULL_HEIGHT, true);
}

flame_rendered = false;

// depth sorting
with(all) {
	var priority = y;
	
	// special rendering cases
	switch(object_index) {
		case oPlate:
			priority = -1;
			break;
		case oDrill:
			if (state != States.Attack) {
				priority = -2;	
			}
			break;
		case oFlame:
			if (active && !silent) {
				global.Interface.Camera.flame_rendered = true;
			}
			break;
		default:
			break;
	}
	
	ds_priority_add(global.Interface.Camera.render_queue, id, priority);
}

// flame radio
if (flame_radio == noone) {
	if (!global.data.Settings.sfx) {
		exit;
	}
	
	if (flame_rendered) {
		var pitch = random_range(0.75, 1.15);
		
		audio_sound_pitch(sfxFlamethrower, pitch);
		
		flame_radio = audio_play_sound(sfxFlamethrower, 0, true);
	}
	
	exit;
}

if (global.data.Settings.sfx) {
	if (!flame_rendered) {
		audio_stop_sound(flame_radio);
		flame_radio = noone;
	}
	
	exit;
}

audio_stop_sound(flame_radio);
flame_radio = noone;

/*
if ((!global.data.Settings.sfx && flame_radio != noone) || (!flame_rendered && flame_radio != noone)) {
	audio_stop_sound(flame_radio);
	
	flame_radio = noone;
	exit;	
}

if (global.data.Settings.sfx && flame_rendered && flame_radio == noone) {
	var pitch = random_range(1, 1);
		
	audio_sound_pitch(sfxFlamethrower, pitch);

	
}*/