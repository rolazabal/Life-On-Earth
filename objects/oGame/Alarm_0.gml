if (global.active_effect != noone && !global.active_effect.paused) {
	if (global.active_effect == global.Effects.HeatResist) {
		with (oPlayer) {
			clock_update();	
		}
	}
	
	global.active_effect = noone;
}