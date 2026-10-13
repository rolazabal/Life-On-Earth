target_room = rDesert;
target_x = 32;
target_y = 2848;
target_dir = global.Directions.E;

function warp() {
	if (global.data.Progress.has_sword) {
		scene_warp(self);	
	} else if (global.active_cutscene == noone) {
		scene_generic(oSceneAnts_old);	
	}
}