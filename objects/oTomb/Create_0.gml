ref = noone;
dialogue = global.Interface.Dialogue.get_diag(SIGNS_FILE_DIAG, "default");

image_speed = 0;

function initialize(_ref) {
	ref = _ref;
	image_index = ref.type;
	y += sprite_get_yoffset(sprite_index);
	dialogue = global.Interface.Dialogue.get_diag_replace(SIGNS_FILE_DIAG, "tomb", ref.bot.name);
}

function talk() {
	if (global.data.Cluster.lost_item != noone
	&& ref != noone && global.data.Cluster.lost_item == ref.bot.name) {
		global.Interface.Game.return_lost_item();
		/*
		var lost_item_dialogue = [
			["...", 4, 0],
			["You left the lost item beside " + ref.bot.name + ".", 2, 0]
		];*/
		dialogue = global.Interface.Dialogue.get_diag_replace(SIGNS_FILE_DIAG, "tomb-return", ref.bot.name); //array_concat(dialogue, lost_item_dialogue);
	}
	
	scene_dialogue(dialogue, noone);
}