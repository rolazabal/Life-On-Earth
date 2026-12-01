if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(d_box)) {
			global.Interface.Game.inventory_add_item(global.Items.locator, 1);
			
			scr_play_sfx(sfxPickup);
			
			if (target_npc != noone) {
				target_npc.activate();	
			}
			
			reac(global.SCENE_UNWANTED_OBJECTS);
			
			end_cutscene();
		}
}