exclude = [oGame, oCamera, oCollisionBox, oPlayer, oHud, oBots, oDesert, oClock, oMapper];

function map() {
	var text = "event_inherited();\n";
	
	with (all) {
		if (array_contains(oMapper.exclude, object_index)) {
			continue;
		}
		
		var _x = x - oMapper.x;
		var _y = y - oMapper.y;
		
		var line = "add_obj(" + string(_x) + ", " + string(_y) + ", " + object_get_name(object_index) + ");\n";
		
		show_debug_message(line);
		
		text += line;
	}
	
	var file = file_text_open_write("structure.txt");
	
	file_text_write_string(file, text);
	
	file_text_close(file);
	
	show_debug_message(working_directory);
}