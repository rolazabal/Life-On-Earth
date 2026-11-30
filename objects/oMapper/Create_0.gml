global.data.Progress.has_sword = true;
global.Interface.Camera.set_target(oPlayer);
global.Interface.Camera.disable_culling();
global.Interface.Camera.set_shader(false);
global.data.Player.hp = global.data.Player.max_hp;
global.Interface.Hud = instance_create_layer(0, 0, "Persistent", oHud);

exclude = [oStrings, oGame, oCamera, oCollisionBox, oPlayer, oHud, oBots, oDesert, oClock, oMapper, oSolarPanelFeet, oSentry];

object_array = [];
sign_array = [];
loot = [];
safe = true;

function map() {
	/*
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
	
	file_text_close(file);*/
	
	// new stuff
	object_array = [];
	sign_array = [];
	
	var structure = {};
	
	// structure properties
	struct_set(structure, "width", room_width);
	struct_set(structure, "height", room_height);
	struct_set(structure, "safe", safe);
	
	var new_loot = [];
	
	var loot_len = array_length(loot);
	for (var i = 0; i < loot_len; i ++) {
		array_push(new_loot, {item: loot[i].item.name, weight: loot[i].weight});
	}
	
	struct_set(structure, "loot", new_loot);
	
	// object map
	with (all) {
		if (array_contains(oMapper.exclude, object_index)) {
			continue;
		}
		
		var object = {};
		
		struct_set(object, "id", object_get_name(object_index));
		struct_set(object, "x", x - oMapper.x);
		struct_set(object, "y", y - oMapper.y);
		
		array_push(oMapper.object_array, object);
		
		if (object_index != oSign) {
			continue;
		}
		
		array_push(oMapper.sign_array, key);
	}
	
	struct_set(structure, "map", object_array);
	struct_set(structure, "signs", sign_array);
	
	var str = json_stringify(structure);
	
	file = file_text_open_write(room_get_name(room) + ".txt");
	
	file_text_write_string(file, str);
	
	file_text_close(file);
}