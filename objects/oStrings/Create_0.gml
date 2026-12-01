Dialogue = {};

FILE_EXT = ".txt";
CHAR_REPLACE = "#";

function load_diag(key) {
	var filename = working_directory + key + FILE_EXT;
	
	// return if not exists
	if (!file_exists(filename)) {
		return;	
	}
	
	// open
	/*
	var json_string = "";
	
	var file = file_text_open_read(filename);
	
	while (!file_text_eof(file)) {
		json_string += file_text_readln(file);
	}
	
	file_text_close(file);*/
	
	var data = scr_read_json_data(filename);//json_parse(json_string);
	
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
	// load if not loaded, be careful with flushing after use though
	if (!diag_is_loaded(key)) {
		load_diag(key);
	}
	
	return Dialogue[$ key][$ subkey];
}

function get_diag_replace(key, subkey, str) {
	var diag = get_diag(key, subkey);
	
	var len = array_length(diag);
	
	var copy = [];
	
	for (var i = 0; i < len; i ++) {
		var l_len = array_length(diag[i]);
		
		var cur_copy = [];
		
		array_copy(cur_copy, 0, diag[i], 0, l_len);
		
		cur_copy[0] = string_replace_all(cur_copy[0], CHAR_REPLACE, str);
		
		array_push(copy, cur_copy);
	}
	
	return copy;
}

function diag_is_loaded(key) {
	return struct_exists(Dialogue, key);	
}

// load sign dialogue
load_diag(SIGNS_FILE_DIAG);