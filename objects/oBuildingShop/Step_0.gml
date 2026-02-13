if (warp == noone) {
	if (global.shop_open) {
		warp = instance_create_layer(x + warp_x, y + warp_y, "Instances", oWarp);
		warp.target_room = rWorkshop;
		warp.target_x = 160;
		warp.target_y = 288;
		warp.target_dir = global.Directions.N;
	}
} else if (!global.shop_open) {
	with(warp) {
		instance_destroy();	
	}
	warp = noone;
}