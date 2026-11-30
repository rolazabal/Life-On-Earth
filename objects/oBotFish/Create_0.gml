dir = global.Directions.W;
bot = global.Bots.Alessandro;

primary = false;

function deactivate() {
	
}

function activate() {
	dir = global.Directions.W;	
}

function talk() {
	// check for lost item
	if (global.data.Cluster.lost_item != noone
	&& global.data.Cluster.lost_item == bot.name
	&& array_contains(global.data.Inventory, global.Items.lost_item)) {
		global.Interface.Game.return_lost_item();
		
		var diag = global.Interface.Dialogue.get_diag("BOTS", "lost-item");
		
		var r = round(random_range(0, array_length(diag) - 1));
		//dialogue = array_concat(dialogue, global.Interface.Bots.lost_item_dialogue[r]);
		scene_dialogue(diag[r], self);
	}
	
	if (primary) {
		var inst = scene_generic(oSceneFishing);
		inst.target_npc = self;
		return;
	}
	
	var dialogue = oFishing.get_dialogue();
	scene_dialogue(dialogue, self);
}