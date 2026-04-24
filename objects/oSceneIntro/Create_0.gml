// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;

diag = noone;

frame1 = 0;
frame2 = 0;

skipp = noone;

player_y = 300;

function initialize() {
	frame1 = new_overlay(sFrames, 0, 0, 0, 1, 0);
	alarm[2] = fade_steps;
	global.Interface.Hud.hide();
	active = true;
}