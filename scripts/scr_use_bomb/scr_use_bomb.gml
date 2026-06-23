function scr_use_bomb(){
	if (room != rDesert || !instance_exists(oMenu)) {
		return false;	
	}
	scene_generic(oSceneBomb);
	return 2;
}