/*
instance_create_layer(352, player_y, "Instances", oPlayer);
oPlayer.dir = global.Directions.N;
global.Interface.Camera.set_target(oPlayer);
global.Interface.Camera.find_target();

skipp = instance_create_layer(352, player_y - 32, "Instances", oCharMovement);
skipp.dir = global.Directions.S;
*/

if (room == rDesert) {
	global.Interface.Camera.x = START_DESERT_X;
	global.Interface.Camera.y = START_DESERT_Y;
	
	fade_in(fade_steps);
	
	alarm[C_ALARM] = SCROLL_STEPS;
	
	seq ++;
} else if (room == rTown) {
	skipp = instance_create_layer(SKIPP_X, SKIPP_Y, "Instances", oCharMovement);
	
	player = instance_create_layer(START_TOWN_X, START_TOWN_Y, "Instances", oPlayer);
	
	player.anim_state = player.AnimStates.HURT;
	
	camera.set_target(player);
	camera.find_target();
	
	overlays[0].alpha = 0;
	overlays[1].alpha = 0;
	overlays[2].alpha = 0;
	
	fade_in(0);
	
	alarm[C_ALARM] = WAIT_STEPS * 2;
	
	seq ++;
} else {
	player = instance_create_layer(START_HQ_X, START_HQ_Y, "Instances", oPlayer);
	
	player.anim_state = player.AnimStates.HURT;
	
	camera.set_target(player);
	camera.find_target();
	
	fade_in(fade_steps);
	
	seq ++;
}