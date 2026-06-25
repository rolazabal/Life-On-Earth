if (!active) {
	exit;	
}

var inst = instance_create_layer(player_x, player_y, "Instances", oPlayer);
inst.dir = player_dir;

fade_in(fade_steps);
		
seq ++;