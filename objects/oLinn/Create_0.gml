dialogue = [["Hello!^ My name is Linn,^ pleasure to make your aquaintance.", 2, 2]];

LEVEL = global.Interface.Game.linn_get_level();

DIAG = [
	[ // level 0
		[["Level 0", 2, 0]],
	],
	[ // level 1
		[["Level 1 ", 2, 0]],
	],
	[ // level 2
		[["Level 2", 2, 0]],
	]
];

BOT_PLACEMENTS = [
	[
		[192, 192]
	],
	[
		[256, 224],
		[480, 224],
	],
	[
		[208, 368],
		[528, 368],
		[144, 448],
		[592, 448]
	]
];

// facing
dir = global.Directions.S;

function deactivate() {
	
}

function activate() {
	dir = global.Directions.S;
}

function talk() {
	var d_arr = DIAG[LEVEL];
	
	var len = array_length(d_arr);
	
	var r = round(random_range(0, len - 1));
	
	scene_dialogue(d_arr[r], self);
}

MORALE_THRES = 3;

function place_bots() {
	// morale check
	if (global.Interface.Bots.morale < MORALE_THRES) {
		scr_play_bgm(ambEerie); // TODO: change this track
		
		return;
	}
	
	// get list of inactive bots
	var bots = [];
	
	var b_len = array_length(global.data.Cluster.bots);
	
	for (var i = 0; i < b_len; i ++) {
		var cur = global.data.Cluster.bots[i];
		
		if (!cur.active) {
			array_push(bots, cur.bot);
		}
	}
	
	var len = array_length(bots);
	
	if (len == 0) {
		return;	
	}
	
	// randomize list
	bots = array_shuffle(bots);
	
	// fill placement buckets
	var p_len = array_length(BOT_PLACEMENTS[LEVEL]);
	
	for (var i = 0; i < len && i < p_len; i ++) {
		var cur = BOT_PLACEMENTS[LEVEL][i];
		
		var inst = instance_create_layer(0, 0, "Instances", oBot);
		
		inst.appear(bots[i]);
		
		inst.x = cur[0];
		inst.y = cur[1];
	}
}