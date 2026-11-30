// Inherit the parent event
event_inherited();

priority = PRIORITY.LOW;

fade_steps = 7;
menu = noone;

function initialize() {
	deac(global.SCENE_UNWANTED_OBJECTS);
	
	fade_out(fade_steps);
	
	active = true;
}