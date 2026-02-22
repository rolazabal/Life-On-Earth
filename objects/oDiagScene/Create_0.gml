// Inherit the parent event
event_inherited();

oPlayer.deactivate();

diag = scr_dialogue(global.dialogue);

// deactive target npc if set (set by player object)
if (global.target_npc != noone) {
	global.target_npc.deactivate();	
}