// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

text1 = [
	["Welcome to my headquarters!^ See,^ while the desert is an unpredictable and dangerous environment,^ exploring it can be massively rewarding.", 2, 0],
	["I've planned many expeditions that yeilded artifacts called {ytreasure} left behind by previous societies.", 2, 0],
	["Sometimes I wonder what kinds of things our cluster will leave behind for future treasurehunters to find,^ such is the nature of life!", 2, 2],
	["{yTreasure} gives us insight into how the ghosts of the past lived their lives,^ invaluable for us as we endeaver to do the same.", 2, 0],
	["Hopefully this talk has gotten you interested in exploring,^ since I think you could help us out with it...", 2, 0],
	["Here!^ Take this sword-axe thingy.^ You can use it to break up materials into smaller,^ portable chunks.", 2, 0],
];
text2 = [
	["Also,^ take these {ybatteries}.^ When the sun is out, you'll loose energy periodically in the desert.^ You can restore energy points with batteries.", 2, 0]
];
text3 = [
	["{gUse the " + global.control_lingo.start + " to open the menu.", 2, 0],
	["{gAlso,^ don't forget to save your progress as you play.^ Have fun!", 2, 0],
];
diag = noone;


function initialize() {
	array_push(global.data.Inventory, global.Items.batteries);
	array_push(global.data.Inventory, global.Items.batteries);
	array_push(global.data.Inventory, global.Items.batteries);
	global.data.Progress.has_sword = true;
	oPlayer.deactivate();
	diag = scr_dialogue(text1, false);
	active = true;
}