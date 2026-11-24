// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

FADE_STEPS = 60;
diag = noone;
BOT_NAME = "Alessandro";

dummy = noone;

START_X = 272;
START_Y = 1184;
TARGET_Y_1 = 1024;
TARGET_Y_2 = 864;
PLAYER_Y_OFF_1 = 128;
PLAYER_Y_OFF_2 = 64;

WAIT_STEPS = 50;
C_ALARM = 2;

DIAG = [["Hi,^ my name is " + BOT_NAME + ".", 2, 0]];

function initialize() {
	oPlayer.deactivate();
	
	fade_out(FADE_STEPS);
	
	//global.Interface.Hud.push();
	
	active = true;
}