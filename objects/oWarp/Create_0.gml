target_room = rShop;
target_x = 238;
target_y = 334;
target_dir = global.Directions.N;

function warp() {
	ds_priority_add(global.cutscene_queue, oWarpScene, PRIORITY.HIGH);
	global.warp = self;
	//instance_deactivate_object(self);
}