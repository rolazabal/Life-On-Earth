player = instance_create_layer(global.warp.target_x, global.warp.target_y, "Instances", oPlayer);
player.dir = global.warp.target_dir;
fade_in(fade_steps);
seq ++;