function scr_load_alarms(){
	var a_names = struct_get_names(Alarms);
	var a_len = array_length(a_names);
	for (var i = 0; i < a_len; i ++) {
		var cur = Alarms[$ a_names[i]];
		
		alarm[cur.index] = cur.store;
	}
}