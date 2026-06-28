dialogue = [["Hello!^ My name is Linn,^ pleasure to make your aquaintance.", 2, 2]];

// facing
dir = global.Directions.S;

items = [
	global.Items.ultra_battery,
	global.Items.bomb,
	global.Items.attruff_juice
];
item = items[round(random_range(0, array_length(items) - 1))];

function deactivate() {
	
}

function activate() {
	dir = global.Directions.S;
}

function talk() {
	var inst = scene_generic(oSceneWanderTrade);
	inst.item = item;
}