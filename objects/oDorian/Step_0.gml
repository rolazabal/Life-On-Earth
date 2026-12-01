if (global.DEMO || !closed || room != rWorkshop) {
	exit;	
}

with (oWarp) {
	scene_warp(self);
	
	instance_destroy();
}