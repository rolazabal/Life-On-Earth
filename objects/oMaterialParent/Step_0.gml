if (!active) {
	exit;	
}

if (!onFloor) {
	onFloor = (abs(point_distance(x, y, target_x, target_y)) < adv);
	
	x = x + lengthdir_x(adv, dir);
	y = y + lengthdir_y(adv, dir);
	
	v_spd -= grav;
	v_y += v_spd * v_fac;
	
	if (onFloor || v_y < 0) {
		v_y = 0;
		v_spd = v_y;
	}
	
	return;
}

if (alarm[Alarms.Despawn.index] == -1) {
	audio_sound_pitch(hit_ground_sfx, 1 + random_range(-.5, .5));
	
	scr_play_sfx(hit_ground_sfx);
	
	alarm[Alarms.Despawn.index] = Alarms.Despawn.steps;
} else if (alarm[Alarms.Anim.index] < 0 && alarm[Alarms.Despawn.index] < Alarms.Despawn.steps / 4) {
	do_flicker();
}

if (!instance_exists(oPlayer) || (global.active_effect != global.Effects.Magnet && global.active_effect != global.Effects.BuffMagnet)) {
	return;	
}

x = lerp(x, oPlayer.x + 8, attract_speed);
y = lerp(y, oPlayer.y + 8, attract_speed);