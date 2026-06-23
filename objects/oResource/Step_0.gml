if (global.Interface.Desert.res_dict[index] < 1) {
	instance_destroy();
	exit;
}

if (alarm[0] > 0) {
	shake();
}