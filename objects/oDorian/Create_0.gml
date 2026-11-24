function queue_upgrade_scene(index, str) {
	global.data.Progress.dorian_upgrades ++;
	
	var inst = scene_generic(oSceneDorianUpgrade);
	
	inst.TREASURE_INDEX = index;
	inst.INSPIRATION_STR = str;
}

function talk() {
	if (global.data.Progress.treasure[0] != 2) {
		scr_play_sfx(sfxCursor);
		
		return;	
	}
	
	var prog = global.data.Progress;
	
	switch(prog.dorian_upgrades) {
		case 0:
			if (prog.treasure[1]  == 2) {
				queue_upgrade_scene(1, "wow,^ advancement 1!^ very cool!");
			}
			break;
		case 1:
			if (prog.treasure[3]  == 2) {
				queue_upgrade_scene(3, "wow,^ advancement 2!^ super cool!");
			}
			break;
		case 2:
			if (prog.treasure[5]  == 2) {
				queue_upgrade_scene(5, "wowza,^ advancement 3!^ ultra cool!");
			}
			break;
	}
	
	scene_generic(oSceneShop);
}

closed = false;

function clock_update() {
	if (global.clock_vars.shop_open) {
		closed = false;
		
		return;	
	}
	
	closed = true;
}