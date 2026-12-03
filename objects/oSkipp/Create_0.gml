FILE_DIAG = "SKIPP";
global.Interface.Dialogue.load_diag(FILE_DIAG);
function fetch_diag(key) {
	return global.Interface.Dialogue.get_diag(FILE_DIAG, key);	
}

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
	
	var check = false;
	
	var t_len = array_length(global.data.Progress.treasure);
	
	for (var i = 0; i < t_len; i ++) {
		if (global.data.Progress.treasure[i] != 1) {
			continue;
		}
		
		if (check) {
			array_push(dialogue, fetch_diag("unlock-chain"));	
		}
		
		check = true;
		
		global.data.Progress.treasure[i] = 2;
		
		dialogue = array_concat(dialogue, fetch_diag("treasure")[i]);
		
		switch(i) {
			case 0:
				global.data.Progress.dorian_intro = true;
				global.data.Progress.skipp_help = false;
				break;
			case 6:
				scene_generic(oSceneCredits);
				break;
			default:
				break;
		}
	}
	// check results
	if (!check) {
		// no locked treasures
		if (global.data.Progress.skipp_help && global.has_entered_desert) {
			global.data.Progress.skipp_help = false;
			
			var inst = scene_generic(oSceneSkippHelp);
			inst.target_npc = id;
			
			return;
		}
		
		var r = random_range(0, 1);
		
		if (r > TREASURE_DIAG_PCT) {
			var diag = fetch_diag("normal");
			var len = array_length(diag);
			dialogue = diag[round(random_range(0, len - 1))];
		} else {
			dialogue = get_desert_dialogue();	
		}
	} else {
		// add opening text
		array_insert(dialogue, 0, fetch_diag("unlock"));
	}
	scene_dialogue(dialogue, self);
}

function get_desert_dialogue() {
	if (array_equals(global.Interface.Desert.res_dict, [])) {
		var diag = fetch_diag("desert-not-generated");
		var len = array_length(diag);
		return diag[round(random_range(0, len - 1))];
	}
	
	var t_len = array_length(global.Interface.Desert.treasures);
	
	if (t_len == 0) {
		var diag = fetch_diag("desert-no-treasure");
		var len = array_length(diag);
		return diag[round(random_range(0, len - 1))];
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
		
		var diag = fetch_diag("desert-treasure");
		var len = array_length(diag[index]);
		return diag[index][round(random_range(0, len - 1))];	
	}
	
	var diag = fetch_diag("desert-treasure-left");
	var len = array_length(diag[unopened_treasures]);
	return diag[unopened_treasures][round(random_range(0, len - 1))];
}