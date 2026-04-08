if (!active || room != rDesert) {
	exit;
}

oGame.hurt_player(1);
alarm[Alarms.Heat.index] = Alarms.Heat.steps;