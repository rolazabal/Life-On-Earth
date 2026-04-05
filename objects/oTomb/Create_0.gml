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
	scene_dialogue(dialogue, noone);
}