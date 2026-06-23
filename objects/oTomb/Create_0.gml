ref = noone;
dialogue = [["Super secret message.", 2, 0]];

image_speed = 0;

function initialize(_ref) {
	ref = _ref;
	image_index = ref.type;
	y += sprite_get_yoffset(sprite_index);
	dialogue = [["Here lies " + ref.bot.name + ".^\nPassed on day " + string(ref.day) + ".", 2, 0]];
}

function talk() {
	if (global.data.Cluster.lost_item != noone
	&& ref != noone && global.data.Cluster.lost_item == ref.bot.name) {
		global.Interface.Game.return_lost_item();
		
		var lost_item_dialogue = [
			["...", 4, 0],
			["You left the lost item beside " + ref.bot.name + ".", 2, 0]
		];
		dialogue = array_concat(dialogue, lost_item_dialogue);
	}
	
	scene_dialogue(dialogue, noone);
}