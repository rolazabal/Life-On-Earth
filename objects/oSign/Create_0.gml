// dialogue
dialogue = [
	["This is my time to shine!", 2, 2],
];

key = "default";

function talk() {
	scene_dialogue(global.Interface.Dialogue.get_diag(SIGNS_FILE_DIAG, key), noone);
}