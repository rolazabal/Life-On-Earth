if (room = rTown) {
	instance_create_layer(544, 288, "Instances", oPlayer);
} else {
	instance_create_layer(352, 64, "Instances", oPlayer);
}
global.Interface.Camera.set_target(oPlayer);
global.Interface.Camera.find_target();
global.Interface.Bots.show();