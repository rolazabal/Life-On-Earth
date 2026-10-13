if (!active) {
	exit;	
}

var inst = instance_create_layer(player_x, player_y, "Instances", oPlayer);
inst.dir = player_dir;

global.Interface.Camera.set_target(inst);
global.Interface.Camera.find_target();

fade_in(fade_steps);
		
seq ++;