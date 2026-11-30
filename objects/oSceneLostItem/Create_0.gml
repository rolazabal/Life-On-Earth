// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

FILE_DIAG = "SCENE_LOST_ITEM";

function initialize() {
	
	oPlayer.deactivate();
	
	d_box = scr_dialogue(fetch_diag("line1"), false);
	
	active = true;
}