/*
instance_create_layer(352, player_y, "Instances", oPlayer);
oPlayer.dir = global.Directions.N;
global.Interface.Camera.set_target(oPlayer);
global.Interface.Camera.find_target();

skipp = instance_create_layer(352, player_y - 32, "Instances", oCharMovement);
skipp.dir = global.Directions.S;
*/

if (room == rDesert) {
	x = START_DESERT_X;
	y = START_DESERT_Y;
	
	//camera.disable_culling();
	
	fade_in(fade_steps);
	
	alarm[C_ALARM] = SCROLL_STEPS;
	
	seq ++;
} else if (room == rTown) {
	player = instance_create_layer(128, 128, "Instances", oPlayer);
	
	player.anim_state = player.AnimStates.HURT;
	
	camera.set_target(oPlayer);
	camera.find_target();
	
	fade_in(fade_steps);
	
	global.Interface.Hud.pull();
	
	seq ++;
}