// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;
d_box = noone;

function initialize() {
	deac(global.SCENE_UNWANTED_OBJECTS);
	
	fade_out(fade_steps);
	
	active = true;
}