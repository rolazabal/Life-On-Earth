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
		["You know,^ I think Dorian would love this.^ I'll send them a scan right away!", 2, 2],
		["{gYou have unlocked {ysolar panel II{g in Dorian's workshop.", 2, 2],
	],
	[
		["Transmitter", 2, 0]
	],
	[
		["upgrade 2", 2, 0],
		["{gYou have unlocked {ysolar panel III{g in Dorian's workshop.", 2, 2],
	],
	[
		["Sequencer. Maybe someone used this to become a robot, i dont really know...", 2, 0]
	],
	[
		["upgrade 3", 2, 0],
		["{gYou have unlocked {ysolar panel IV{g in Dorian's workshop.", 2, 2],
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

// facing
dir = global.Directions.S;

function deactivate() {
	
}

function activate() {
	dir = global.Directions.S;
}

function talk() {
	if (!global.data.Progress.has_sword) {
		scene_generic(oSceneHQ);
		return;
	}
	var check = false;
	var dialogue = [];
	var collected = global.data.Progress.locked_treasures;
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
		// credits check
		if (index == 6) {
			scene_generic(oSceneCredits);
		}
	}
	// check results
	if (!check) {
		// no locked treasures
		var len = array_length(normal_dialogue);
		dialogue = normal_dialogue[round(random_range(0, len - 1))];
	} else {
		// add opening text
		array_insert(dialogue, 0, unlock_text);
	}
	scene_dialogue(dialogue, self);
}