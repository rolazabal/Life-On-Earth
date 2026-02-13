// dialogue
dialogue = [
	["This is my time to shine!", 2, 2],
];

function talk() {
	ds_priority_add(global.cutscene_queue, oDiagScene, PRIORITY.HIGH);
	global.dialogue = dialogue;
}