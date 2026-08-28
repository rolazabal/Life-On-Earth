if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(d_box)) {
			with (oLostItem) {
				instance_destroy();
			}
			
			global.Interface.Bots.item = noone;
			
			scr_play_sfx(sfxPickup);
			
			//array_push(global.data.Inventory, global.Items.lost_item);
			global.Interface.Game.inventory_add_item(global.Items.lost_item, 1);
			
			oPlayer.activate();
			
			end_cutscene();
		}
}