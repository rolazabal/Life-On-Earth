if (room != rWorkshop) {
	exit;	
}

with (oCharMovement) {
	sprite_index = sMagic;
	
	if (global.data.Progress.treasure[0] != 2) {
		instance_destroy();
	}
}