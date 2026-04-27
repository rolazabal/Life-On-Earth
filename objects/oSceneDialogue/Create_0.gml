// Inherit the parent event
event_inherited();

dialogue = [];
target_npc = noone;

function initialize() {
	
	oPlayer.deactivate();
	// deactive target npc if set (set by player object)
	if (target_npc != noone) {
		target_npc.deactivate();	
	}
	
	d_box = scr_dialogue(dialogue, false);
	
	with (oEnemy) {
		deactivate();	
	}
	
	active = true;
}