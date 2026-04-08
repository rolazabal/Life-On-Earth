// dynamically build dialogue array from these in talk function!
unlock_text = ["You found a {ytreasure}?^ Let me see...", 2, 0];
unlock_chain_text = ["Another {ytreasure}?!", 2, 2];
treasure_dialogue = [
	[
		["Incredible!^ I've only ever seen bits and pieces of one of these!", 2, 2],
		["Before us robots came to inhabit Earth,^ {yother life} forms thrived here.^ They disappeared long long ago though.", 2, 0],
		["It seems they highly valued containers like these.^ My theory: ^these must have served as stores of energy.", 2, 0]
	],
	[
		["Did you notice this writing on the surface?^ It's typical of those creatures I was telling you about.", 2, 0],
		["Our language is strikingly similar to theirs...^^ .^.^.^^ Hm.^.^.^^ Yeah.^.^.^^ This is some science-y stuff for sure!", 2, 0],
		["You know,^ I think {yDorian} would love this.^ I'll send them a scan right away!", 2, 2]
	],
	[
		["satellite part", 2, 0]
	],
	[
		["upgrade 2", 2, 0]
	],
	[
		["upgrade 3", 2, 0]
	],
	[
		["sequencer", 2, 0]
	],
	[
		["hair", 2, 0]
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
	var check = false;
	var dialogue = [];
	var collected = global.data.Progress.collected_treasures;
	var t_len = array_length(collected);
	for (var i = 0; i < t_len; i ++) {
		var cur = global.Treasures[collected[i]];
		// skip unlocked treasures
		if (cur.unlocked) {
			continue;	
		}
		check = true;
		cur.unlocked = true;
		// check for unlock chain
		if (array_length(dialogue) > 0) {
			array_push(dialogue, unlock_chain_text);	
		}
		// add dialogue for treasure
		var d_len = array_length(treasure_dialogue[collected[i]]);
		for (var j = 0; j < d_len; j ++) {
			array_push(dialogue, treasure_dialogue[collected[i]][j]);
		}
	}
	// check results
	if (!check) {
		// no locked treasures
		dialogue = [["You can show me any {ytreasures} you find in the desert!", 2, 0]];
	} else {
		// add opening text
		array_insert(dialogue, 0, unlock_text);
	}
	scene_dialogue(dialogue, self);
}