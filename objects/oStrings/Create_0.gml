Dialogue = {};

FILE_EXT = ".txt";

function load_diag(key) {
	var filename = working_directory + key + FILE_EXT;
	
	// return if not exists
	if (!file_exists(filename)) {
		return;	
	}
	
	// open
	var json_string = "";
	
	var file = file_text_open_read(filename);
	
	while (!file_text_eof(file)) {
		json_string += file_text_readln(file);
	}
	
	file_text_close(file);
	
	var data = json_parse(json_string);
	
	// copy object data into new object
	var keys = variable_struct_get_names(data);
	var len = array_length(keys);
	
	var new_object = {};
	
	for (var i = 0; i < len; i ++) {
		var cur_key = keys[i];
		
		var cur_value = data[$ cur_key];

		struct_set(new_object, cur_key, cur_value);
	}
	
	// add new object to Strings object
	struct_set(Dialogue, key, new_object);
}

function flush_diag(key) {
	// return if key not exists
	if (!struct_exists(Dialogue, key)) {
		return;	
	}
	
	// remove object w/ key from Strings object
	struct_remove(Dialogue, key);
}

function get_diag(key, subkey) {
	// return value as array [string, speed, effect]
	return Dialogue[$ key][$ subkey];
}

function diag_is_loaded(key) {
	return struct_exists(Dialogue, key);	
}

// load sign dialogue
load_diag(SIGNS_FILE_DIAG);