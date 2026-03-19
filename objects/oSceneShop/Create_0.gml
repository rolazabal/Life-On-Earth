// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

cur_menu = noone;
basura = noone;

function initialize() {
	oPlayer.deactivate();
	cur_menu = instance_create_layer(0, 0, "Persistent", oShopMenu);
	basura = ds_queue_create();
	active = true;
}