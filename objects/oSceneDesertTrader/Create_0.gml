// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

fade_steps = 7;
menu = noone;

basura = ds_queue_create();

item = global.Items.battery;

diag = noone;

FILE_DIAG = "SCENE_DESERT_TRADER";

function initialize() {
	deac(global.SCENE_UNWANTED_OBJECTS);
	
	//fade_out(fade_steps);
	diag = scr_dialogue(fetch_diag("greet"), false);
	
	active = true;
}

function configure_panel() {
	menu.parent = id;
	menu.inventory = [
		item
	];
	menu.init_choices();
}