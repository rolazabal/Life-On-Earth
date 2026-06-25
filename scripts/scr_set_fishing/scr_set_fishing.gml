function scr_set_fishing(isTrue){
	if (room == rLagoon) {
		scene_generic(oSceneReloadRoom);
	}
	
	scr_set_data("Cluster", "fishing", isTrue);
}