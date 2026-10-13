// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;
//t_inst = noone;
treasure = noone;

UNWANTED = [oPlayer, oSentry, oFlame, oDrill];

P_X = oPlayer.x + 16;
P_Y = oPlayer.y + 16;

CAM = global.Interface.Camera;
C_SPD = 10;
C_ALARM = 2;
c_dir = 0;
c_dist = 0;

diag = noone;

DIAG_FOUND = [["Treasure located successfully.", 2, 0]];
DIAG_NOT_FOUND = [["No treasure located.", 2, 0]];

WAIT_STEPS = 120;

function initialize() {
	deac(UNWANTED);
	
	fade_out(fade_steps);
	
	scr_play_sfx(sfxLocator);
	
	var t_len = array_length(global.Interface.Desert.treasures);
	
	for (var i = 0; i < t_len && treasure == noone; i ++) {
		var t = global.Interface.Desert.treasures[i];
		
		if (global.Interface.Desert.struct_state[t.struct_index][t.state_index]) {
			continue;	
		}
		
		treasure = t;
	}
	
	active = true;
}