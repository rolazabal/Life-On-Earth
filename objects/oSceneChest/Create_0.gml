// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

item = global.Items.batteries;
dialogue = [];


function initialize() {
	
	oPlayer.deactivate();
	
	dialogue = [["You found {y" + item.name + "} inside the chest!", 2, 0]];
	d_box = scr_dialogue(dialogue, false);
	
	array_push(global.data.Inventory, item);
	
	with (oSentry) {
		deactivate();	
	}
	
	active = true;
	
}