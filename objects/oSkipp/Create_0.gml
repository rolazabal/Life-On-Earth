// dynamically build dialogue array from these in talk function!
unlock_text = ["You found a {ytreasure}?^ Let me see...", 2, 0];
unlock_chain_text = ["Another {ytreasure}?!", 2, 2];
treasure_dialogue = [
	[
		["Incredible!^ I've only ever seen bits and pieces of one of these!", 2, 2],
		["Before us robots came to inhabit Earth,^ {yother life forms} thrived here.^ They disappeared long long ago though.", 2, 0],
		["It seems they highly valued containers like these.^ My theory: ^these must have served as stores of energy.", 2, 0]
	],
	[
		["Did you notice this writing on the surface?^ It's typical of those creatures I was telling you about.", 2, 0],
		["Our language is strikingly similar to theirs...^^ .^.^.^^ Hm.^.^.^^ Yeah.^.^.^^ This is some science-y stuff for sure!", 2, 0],
		["I think Dorian would be interested in this.", 2, 0]
	],
	[
		["Transmitter", 2, 0]
	],
	[
		["upgrade 2", 2, 0],
		/*["{gYou have unlocked {ysolar panel III{g in Dorian's workshop.", 2, 2],*/
	],
	[
		["Sequencer. Maybe someone used this to become a robot, i dont really know...", 2, 0]
	],
	[
		["upgrade 3", 2, 0],
		/*["{gYou have unlocked {ysolar panel IV{g in Dorian's workshop.", 2, 2],*/
	],
	[
		["hair... it seems like you were manufactured by humans lol.", 2, 0]
	]
];

normal_dialogue = [
	[["Nothing has a fixed location in the desert.^ It's strong winds and shifting sands make sure of this.", 2, 0]],
	[["It's easy to get lost in the desert if you're not careful.^ Try to keep track of the places you've been to.", 2, 0]],
	[["The headquarters is always open for business!", 2, 0]],
	[["If you are attacked,^ do not be afraid to fight back!^ Swing your sword-axe with all your might!!", 2, 2]]
];

DESERT_NOT_GENERATED_DIAG = [
	[["My view of the desert is too blurry to see any structures.^ Come back later.", 2, 0]],
	[["Hey,^ could you step out into the desert for me?^ I can't seem to make anything out right now.", 2, 0]]
];

DESERT_NO_TREASURE_DIAG = [
	[["Looks like the desert is clear of any structures today.", 2, 0]],
	[["I'm not seeing anything of note out there.^ I'll let you know if I spot something.", 2, 0]]
];

DESERT_TREASURE_LEFT_DIAG = [
	[
		[["Thanks for exploring that structure.^ I think that's all for now.", 2, 0]],
		[["I'll let you know if I spot any other structures of interest.^ I'm not seeing any more at the moment.", 2, 0]]
	],
	[
		[["There's still another structure I'd like you to explore out there!", 2, 0]],
	]
];

DESERT_TREASURE_DIAG = [
	[
		[["I spotted a structure in the desert!^ If you find anything interesting inside bring it back to me!", 2, 0]],
	],
	[
		[["I see two structures in the desert right now worth exploring!^ How exciting!", 2, 2]],
	]
];

// facing
dir = global.Directions.S;

function deactivate() {
	
}

function activate() {
	dir = global.Directions.S;
}

TREASURE_DIAG_PCT = .4;

function talk() {
	var dialogue = [];

	//var collected = [];//global.data.Progress.locked_treasures;
	
	var check = false;
	
	var t_len = array_length(global.data.Progress.treasure);
	
	for (var i = 0; i < t_len; i ++) {
		if (global.data.Progress.treasure[i] != 1) {
			continue;
		}
		
		if (check) {
			array_push(dialogue, unlock_chain_text);	
		}
		
		check = true;
		
		global.data.Progress.treasure[i] = 2;
		
		dialogue = array_concat(dialogue, treasure_dialogue[i]);
		
		switch(i) {
			case 0:
				global.data.Progress.dorian_intro = true;
				break;
			case 6:
				scene_generic(oSceneCredits);
				break;
			default:
				break;
		}
	}
	/*
	while(array_length(collected) > 0) {
		check = true;
		
		var index = array_pop(collected);
		
		var t = global.Treasures[index];
		
		global.data.Progress[$ t.unlock] = true;
		// check for unlock chain
		if (array_length(dialogue) > 0) {
			array_push(dialogue, unlock_chain_text);	
		}
		// add dialogue for treasure
		var d_len = array_length(treasure_dialogue[index]);
		for (var i = 0; i < d_len; i ++) {
			array_push(dialogue, treasure_dialogue[index][i]);
		}
		// dorian check
		if (index == 0) {
			global.data.Progress.dorian_intro = true;	
		}
		// credits check
		if (index == 6) {
			scene_generic(oSceneCredits);
		}
	}*/
	// check results
	if (!check) {
		// no locked treasures
		var r = random_range(0, 1);
		
		if (r > TREASURE_DIAG_PCT) {
			var len = array_length(normal_dialogue);
			dialogue = normal_dialogue[round(random_range(0, len - 1))];
		} else {
			dialogue = get_desert_dialogue();	
		}
	} else {
		// add opening text
		array_insert(dialogue, 0, unlock_text);
	}
	scene_dialogue(dialogue, self);
}

function get_desert_dialogue() {
	if (global.Interface.Desert.res_dict == []) {
		var len = array_length(DESERT_NOT_GENERATED_DIAG);
		return DESERT_NOT_GENERATED_DIAG[round(random_range(0, len - 1))];
	}
	
	var t_len = array_length(global.Interface.Desert.treasures);
	
	if (t_len == 0) {
		var len = array_length(DESERT_NO_TREASURE_DIAG);
		return DESERT_NO_TREASURE_DIAG[round(random_range(0, len - 1))];
	}
	
	var unopened_treasures = 0;
	
	for (var i = 0; i < t_len; i ++) {
		var t_cur = global.Interface.Desert.treasures[i];
		
		if (!global.Interface.Desert.struct_state[t_cur.struct_index][t_cur.state_index]) {
			unopened_treasures ++;	
		}
	}
	
	if (unopened_treasures == t_len) {
		var index = unopened_treasures - 1;
		
		var len = array_length(DESERT_TREASURE_DIAG[index]);
		return DESERT_TREASURE_DIAG[index][round(random_range(0, len - 1))];	
	}
	
	var len = array_length(DESERT_TREASURE_LEFT_DIAG[unopened_treasures]);
	return DESERT_TREASURE_LEFT_DIAG[unopened_treasures][round(random_range(0, len - 1))];
}