function scr_set_fishing(isTrue){
	if (room == rLagoon) {
		scene_generic(oSceneReloadRoom);
	}
	
	global.clock_vars.fishing = isTrue;
}