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

if (alarm[0] < 0) {
	scr_play_sfx(hit_ground_sfx);
	alarm[0] = despawn_steps;
} else if (alarm[1] < 0 && alarm[0] < despawn_steps / 4) {
	alarm[1] = flicker_steps;
}

if (!instance_exists(oPlayer) || global.active_effect != global.Effects.Magnet) {
	return;	
}

x = lerp(x, oPlayer.x + 8, attract_speed);
y = lerp(y, oPlayer.y + 8, attract_speed);