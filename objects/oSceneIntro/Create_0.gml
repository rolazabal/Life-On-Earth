// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 120;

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

START_DESERT_X = 4000;
START_DESERT_Y = 4000; // +- random
START_TOWN_X = 368;
START_TOWN_Y = 1008;
SKIPP_SPD = 32;
SKIPP_X = 272;
SKIPP_Y = 848;
SKIPP_DIST = 96;
START_HQ_X = 128;
START_HQ_Y = 64;


C_ALARM = 2;
WAIT_STEPS = 180;
FLASH_STEPS = 15;
FLASH_SFX = sfxFlash;
SKIPP_TURN_STEPS = 55;
SKIPP_WAIT_STEPS = 90;

X_SPEED = -3;
Y_SPEED = -1;
SCROLL_STEPS = 260;

camera = global.Interface.Camera;

player = noone;
skipp = noone;

function initialize() {
	// screen black
	global.Interface.Hud.hide();
	fade_out(0);
	
	//fade menu music
	if (global.bgm_radio != noone) {
		audio_sound_gain(global.bgm_radio, 0, 1000);	
	}
	
	// wait
	alarm[C_ALARM] = WAIT_STEPS;
	
	active = true;
}