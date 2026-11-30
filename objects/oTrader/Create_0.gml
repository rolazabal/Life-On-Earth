// facing
dir = global.Directions.S;

ITEMS = [
	global.Items.locator,
	global.Items.bomb,
	global.Items.attruff_juice
];
item = ITEMS[round(random_range(0, array_length(ITEMS) - 1))];

function deactivate() {
	
}

function activate() {
	dir = global.Directions.S;
}

function talk() {
	var inst = scene_generic(oSceneDesertTrader);
	inst.item = item;
}