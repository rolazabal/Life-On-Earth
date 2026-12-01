if (!active || cur_room == rTown) {
	exit;
}

var inst = instance_create_layer(544, 288 - 32, "Instances", oPlayer);

global.Interface.Camera.set_target(inst);
global.Interface.Camera.find_target();

seq ++;