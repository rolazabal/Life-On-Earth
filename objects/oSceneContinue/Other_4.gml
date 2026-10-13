if (room == rTown) {
	instance_create_layer(TOWN_X, TOWN_Y, "Instances", oPlayer);
} else {
	instance_create_layer(HQ_X, HQ_Y, "Instances", oPlayer);
	
	with (oSkipp) {
		instance_destroy();
	}
}

global.Interface.Camera.set_target(oPlayer);

global.Interface.Camera.find_target();