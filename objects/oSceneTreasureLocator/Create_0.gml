// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;
t_inst = noone;

UNWANTED = [oPlayer, oSentry, oFlame, oDrill];

P_X = oPlayer.x;
P_Y = oPlayer.y;

CAM = global.Interface.Camera;
C_SPD = 10;
C_ALARM = 2;
c_dir = 0;
c_dist = 0;

d_box = noone;

DIAG_FOUND = [["Treasure located successfully.", 2, 0]];
DIAG_NOT_FOUND = [["No treasure located.", 2, 0]];

WAIT_STEPS = 120;

function initialize() {
	deac(UNWANTED);
	
	fade_out(fade_steps);
	
	scr_play_sfx(sfxLocator);
	
	active = true;
}