global.data.Progress.has_sword = true;
global.Interface.Camera.set_target(oPlayer);
global.Interface.Camera.disable_culling();
global.Interface.Camera.set_shader(false);
global.data.Player.hp = global.data.Player.max_hp;
global.Interface.Hud = instance_create_layer(0, 0, "Persistent", oHud);

exclude = [oGame, oCamera, oCollisionBox, oPlayer, oHud, oBots, oDesert, oClock, oMapper, oSolarPanelFeet, oSentry];

function map() {
	var text = "size: " + string(room_width) + "x" + string(room_height) + "\n\nevent_inherited();\n\n";
	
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
	
	var file = file_text_open_write(room_get_name(room) + ".txt");
	
	file_text_write_string(file, text);
	
	file_text_close(file);
}