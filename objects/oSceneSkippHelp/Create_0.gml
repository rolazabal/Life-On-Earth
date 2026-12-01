// Inherit the parent event
event_inherited();

FILE_DIAG = "SCENE_SKIPP_HELP";
target_npc = noone;

priority = PRIORITY.MEDIUM;

function initialize() {
	
	deac(global.SCENE_UNWANTED_OBJECTS);
	
	// deactive target npc if set by caller of scene_dialogue
	with (target_npc) {
		deactivate();
		if (object_index == oBot || object_is_ancestor(object_index, oBot)) {
			dir = round(point_direction(0, 0, -lengthdir_x(1, oPlayer.dir), -lengthdir_y(1, oPlayer.dir)));	
		}
	}
	
	d_box = scr_dialogue(fetch_diag("line1"), false);
	
	active = true;
}