function queue_upgrade_scene(index) {
	global.data.Progress.dorian_upgrades ++;
	
	var inst = scene_generic(oSceneDorianUpgrade);
	
	inst.TREASURE_INDEX = index;
}

function talk() {
	if (global.data.Progress.treasure[0] != 2) {
		scr_play_sfx(sfxPositive);
		
		return;	
	}
	
	var prog = global.data.Progress;
	
	if (prog.dorian_shop_tutorial) {
		prog.dorian_shop_tutorial = false;
			
		var diag = global.Interface.Dialogue.get_diag("DORIAN", "tutorial");	
		
		scene_dialogue(diag, noone);	
	}
	
	switch(prog.dorian_upgrades) {
		case 0:
			if (prog.treasure[1] == 2) {
				queue_upgrade_scene(1);
			}
			break;
		case 1:
			if (prog.treasure[3] == 2) {
				queue_upgrade_scene(3);
			}
			break;
		case 2:
			if (prog.treasure[5] == 2) {
				queue_upgrade_scene(5);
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