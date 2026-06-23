function scr_read_settings(){
	if(!file_exists(SETTINGS_FILE)) {
		//scr_write_settings(); ?
		return;
	}
	
	ini_open(SETTINGS_FILE);
	
	var keys = struct_get_names(global.data.Settings);
	var k_len = array_length(keys);
	for (var i = 0; i < k_len; i ++) {
		var value = ini_read_real("Settings", keys[i], 1);
		global.data.Settings[$ keys[i]] = value;
	}
	
	ini_close();
}