// Inherit the parent event
event_inherited();

TREASURE_INDEX = 1;

FILE_DIAG = "SCENE_DORIAN_UPGRADE";

C_ALARM = 2;

DORIAN_SPD = 30;
DORIAN_DIST = 128;
WAIT_STEPS = 120;

INVENTION_SFX = sfxBuild;

dorian = noone;

diag = noone;

priority = PRIORITY.MEDIUM;

function initialize() {
	oPlayer.deactivate();
	
	var dialogue = global.Interface.Dialogue.get_diag_replace(FILE_DIAG, "line1", global.Treasures[TREASURE_INDEX].name);
	
	var key = "upgrade1";
	
	switch (TREASURE_INDEX) {
		case 5:
			key = "upgrade3";
			break;
		case 3:
			key = "upgrade2";
			break;
	}
	
	dialogue = array_concat(dialogue, fetch_diag(key));
	
	diag = scr_dialogue(dialogue, false);
	
	dorian = oCharMovement;
	
	active = true;
}