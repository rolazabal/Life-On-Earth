if (!global.debug || room != rDesert) {
	exit;	
}

for (var i = 0; i < DEBUG_NUMBER; i ++) {
	if (keyboard_check_pressed(ord(string(i + 1))))	{
		debug_states[i] = !debug_states[i];	
	}
}

if (keyboard_check_pressed(ord("G"))) {
	day = -lifespan;
	spawn_player = true;
	room_restart();
}

if (spawn_player && !instance_exists(oPlayer)) {
	var inst = instance_create_layer(global.Interface.Camera.x, global.Interface.Camera.y, "Instances", oPlayer);	
	inst.activate();
	spawn_player = false;
}