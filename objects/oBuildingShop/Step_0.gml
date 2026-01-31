if (warp.object_index == oCollisionBox) {
	if (global.shop_open) {
		with(warp) {
			instance_destroy();	
		}
		warp = instance_create_layer(x + 32, (32 * 3) + y, "Instances", oWarp);
		warp.target_room = rShop;
		warp.target_x = 240;
		warp.target_y = 320;
		warp.target_dir = global.Directions.N;
	}
} else if (!global.shop_open) {
	with(warp) {
		instance_destroy();	
	}
	warp = instance_create_layer(x + 32, (32 * 3) + y, "Instances", oCollisionBox);
}