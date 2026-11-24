// Inherit the parent event
event_inherited();

locked = false;

image_speed = 0;
animation_steps = round(15 / image_number);

function warp() {
	if (locked) {
		return;	
	}
	scene_warp(self);
}

function talk() {
	if (!locked) {
		return;
	}
	scene_dialogue(global.Interface.Dialogue.get_diag(SIGNS_FILE_DIAG, "door"), noone);
}

function do_open() {
	alarm[0] = animation_steps;	
}