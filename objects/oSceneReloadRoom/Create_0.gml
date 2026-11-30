// Inherit the parent event
event_inherited();

priority = PRIORITY.LOW;

fade_steps = 30;

player_dir = global.Directions.S;
player_x = 0;
player_y = 0;

function initialize() {
	player_dir = oPlayer.dir;
	player_x = oPlayer.x;
	player_y = oPlayer.y;
	
	deac(global.SCENE_UNWANTED_OBJECTS);
	
	fade_out(fade_steps);
	
	active = true;
}