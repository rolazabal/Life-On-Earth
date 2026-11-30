// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

item = global.Items.batteries;


function initialize() {
	
	deac(global.SCENE_UNWANTED_OBJECTS);
	
	var diag = global.Interface.Dialogue.get_diag_replace(SIGNS_FILE_DIAG, "chest", item.name);
	
	d_box = scr_dialogue(diag, false);
	
	oGame.inventory_add_item(item, 1);
	
	active = true;
	
}