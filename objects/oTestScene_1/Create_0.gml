event_inherited();

diag1 = noone;
img1 = -1;

function initialize() {
	oPlayer.deactivate();
	active = true;
}

function new_dialogue(dialogue) {
	var inst = instance_create_layer(0, 0, "Persistent", oDialogue);
	inst.lines = dialogue;
	return inst;	
}