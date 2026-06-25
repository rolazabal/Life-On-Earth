dir = global.Directions.W;
bot = global.Bots.Alessandro;

primary = false;

function deactivate() {
	
}

function activate() {
	dir = global.Directions.W;	
}

function talk() {
	if (primary) {
		var inst = scene_generic(oSceneFishing);
		inst.target_npc = self;
		return;
	}
	
	var dialogue = oFishing.get_dialogue();
	scene_dialogue(dialogue, self);
}