// Inherit the parent event
event_inherited();

oPlayer.deactivate();

cur_menu = instance_create_layer(0, 0, "Persistent", oShopMenu);

basura = ds_queue_create();