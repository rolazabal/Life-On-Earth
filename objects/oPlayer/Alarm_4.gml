if (!active || room != rDesert) {
	exit;
}

clock_update();

if (!is_hot) {
	exit;	
}

oGame.hurt_player(1);

alarm[Alarms.Heat.index] = Alarms.Heat.steps * (1 + (global.active_effect == global.Effects.HeatResist));