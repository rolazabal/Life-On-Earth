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
	
	d_box = new_dialogue(dialogue);
	
	active = true;
	
}

function new_dialogue(dialogue) {
	var inst = instance_create_layer(0, 0, "Persistent", oDialogue);
	inst.lines = dialogue;
	return inst;	
}