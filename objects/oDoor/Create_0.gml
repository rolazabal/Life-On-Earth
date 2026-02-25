// Inherit the parent event
event_inherited();

image_speed = 0;
animation_steps = round(15 / image_number);

function warp() {
	scene_warp(self);
}