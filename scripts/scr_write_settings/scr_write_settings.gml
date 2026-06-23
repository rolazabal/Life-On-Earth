function scr_write_settings(){
	file_delete(SETTINGS_FILE);
	ini_open(SETTINGS_FILE);
	var keys = struct_get_names(global.data.Settings);
	var k_len = array_length(keys);
	for (var j = 0; j < k_len; j ++) {
		var value = global.data.Settings[$ keys[j]];
		ini_write_real("Settings", keys[j], value);
	}
	ini_close();
}