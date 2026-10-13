if (!active || room != rDesert) {
	exit;
}

clock_update();

if (!is_hot) {
	exit;	
}

scr_play_sfx(sfxHurt);
oGame.hurt_player(1);

alarm[Alarms.Heat.index] = Alarms.Heat.steps;