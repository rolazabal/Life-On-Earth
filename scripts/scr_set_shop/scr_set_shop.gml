function scr_set_shop(isOpen){
	if (!isOpen && room == rWorkshop) {
		// kick player out
		with(oWarp) {
			scene_warp(self);	
		}
	}
	
	scr_set_data("Shop", "open", isOpen);
}