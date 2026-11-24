// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

fade_steps = 7;
menu = noone;

unwanted = [oSentry, oMaterialMetal, oMaterialPlastic, oMaterialRock, oFlame, oDrill];

basura = ds_queue_create();

item = global.Items.battery;

diag = noone;

DIAG_GREET = [
	["Hello.^ I have been travelling this desert and have found some interesting items.", 2, 0],
	["Care to take a look?", 2, 0]
];

DIAG_BYE = [
	["See ya!", 2, 0],
];

function initialize() {
	oPlayer.deactivate();
	
	deac(unwanted);
	
	//fade_out(fade_steps);
	diag = scr_dialogue(DIAG_GREET, false);
	
	active = true;
}

function configure_panel() {
	menu.parent = id;
	menu.inventory = [
		item
	];
	menu.init_choices();
}