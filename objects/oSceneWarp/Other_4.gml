if (!active) {
	exit;
}

if (room == rTown) {
	var bot = collision_rectangle(warp_obj.target_x, warp_obj.target_y,
		warp_obj.target_x + 32, warp_obj.target_y + 32, oBot, false, true);
		
	if (bot != noone) {
		bot.find_place();	
	}
}

var player = instance_create_layer(warp_obj.target_x, warp_obj.target_y, "Instances", oPlayer);

global.Interface.Camera.set_target(player);

global.Interface.Camera.find_target();

player.dir = warp_obj.target_dir;

deac(global.SCENE_UNWANTED_OBJECTS);

fade_in(fade_steps);

seq ++;