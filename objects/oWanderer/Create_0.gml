dialogue = [["Hello!^ My name is Linn,^ pleasure to make your aquaintance.", 2, 2]];

// facing
dir = global.Directions.S;

function deactivate() {
	
}

function activate() {
	dir = global.Directions.S;
}

function talk() {
	scene_generic(oSceneWanderTrade);
}