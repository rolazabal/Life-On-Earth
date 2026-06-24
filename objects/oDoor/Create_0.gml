// Inherit the parent event
event_inherited();

locked = false;

locked_dialogue = [["The door is locked.", 2, 0]];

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
	scene_dialogue(locked_dialogue, noone);
}

function do_open() {
	alarm[0] = animation_steps;	
}