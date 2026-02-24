// Inherit the parent event
event_inherited();

image_speed = 0;
animation_steps = round(15 / image_number);

function warp() {
	scr_play_sfx(sfxDoor);
	alarm[0] = animation_steps;
	ds_priority_add(global.cutscene_queue, oWarpScene, PRIORITY.HIGH);
	global.warp = self;
}