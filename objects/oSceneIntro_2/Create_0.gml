// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;

diag = noone;

//frame1 = 0;
//frame2 = 0;

//skipp = noone;

//player_y = 300;

/*
function initialize() {
	frame1 = new_overlay(sFrames, 0, 0, 0, 1, 0);
	alarm[2] = fade_steps;
	global.Interface.Hud.hide();
	active = true;
}
*/

START_DESERT_X = 12400;
START_DESERT_Y = 4000; // +- random
START_TOWN_X = 0;
START_TOWN_Y = 0;


C_ALARM = 2;
WAIT_STEPS = 120;

X_SPEED = -20;
Y_SPEED = -12;
SCROLL_STEPS = 240;

camera = global.Interface.Camera;

player = noone;

function initialize() {
	// screen black
	global.Interface.Hud.hide();
	fade_out(0);
	
	// wait
	alarm[C_ALARM] = WAIT_STEPS;
	
	active = true;
}