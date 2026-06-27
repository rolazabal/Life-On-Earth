// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

fade_steps = 7;
menu = noone;

unwanted = [oSentry, oMaterialMetal, oMaterialPlastic, oMaterialRock, oFlame];

basura = ds_queue_create();

function initialize() {
	oPlayer.deactivate();
	
	deac(unwanted);
	
	fade_out(fade_steps);
	
	active = true;
}

function configure_panel() {
	menu.parent = id;
	menu.stock = [
		global.Items.bomb
	];
	menu.init_choices();
}