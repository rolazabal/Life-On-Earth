function scr_use_locator(){
	if (room != rDesert || !instance_exists(oMenu)) {
		return false;	
	}
	scene_generic(oSceneTreasureLocator);
	return 2;
}