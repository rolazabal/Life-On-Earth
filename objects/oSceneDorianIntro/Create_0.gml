// Inherit the parent event
event_inherited();

FILE_DIAG = "SCENE_DORIAN_INTRO";

priority = PRIORITY.HIGH;

fade_steps = 30;

DORIAN_X = 320;
DORIAN_Y = 528 + 32;
PLAYER_X = 512;
PLAYER_Y = 640;

dorian = noone;

diag = noone;

DORIAN_SPD = 32;
PLAYER_SPD = 32;

WAIT_STEPS = 80;
C_ALARM = 2;

FIX_SFX = sfxBuild;

function initialize() {
	global.data.Progress.dorian_intro = false;
	
	global.Interface.Dialogue.load_diag(FILE_DIAG);
	
	oPlayer.deactivate();
	
	global.Interface.Hud.push();
	
	fade_out(fade_steps);
	
	active = true;
	
	if (global.DEMO) {	
		global.demo_stage = 1;
		global.Interface.Game.alarm[1] = global.DEMO_TIMER_1;
	}
}