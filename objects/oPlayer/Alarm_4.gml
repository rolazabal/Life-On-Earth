if (!active || room != rDesert) {
	exit;
}

clock_update();

if (!is_hot) {
	exit;	
}

if (global.active_effect != global.Effects.HeatResist) {
	scr_play_sfx(sfxHurt);
	oGame.hurt_player(1);
}

alarm[Alarms.Heat.index] = Alarms.Heat.steps;