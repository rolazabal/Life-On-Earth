function scr_find_item(name) {
	var names = struct_get_names(global.Items);
	var i_len = array_length(names);
	for (var i = 0; i < i_len; i ++) {
		var i_name = global.Items[$ names[i]].name;
		if (i_name == name) {
			return names[i];
		}
	}
	return false;
}