function scr_find_bot(name){
	var bots = struct_get_names(global.Bots);
	var len = array_length(bots);
	for (var i = 0; i < len; i ++) {
		var bot = global.Bots[$ bots[i]];	
		if (name == bot.name) {
			return bot;
		}
	}
	return false;
}