if (!closed || room != rWorkshop) {
	return;	
}

with (oWarp) {
	scene_warp(self);
	
	instance_destroy();
}