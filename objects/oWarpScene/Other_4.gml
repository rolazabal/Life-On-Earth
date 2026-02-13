var player = instance_create_layer(global.warp.target_x, global.warp.target_y, "Instances", oPlayer);
oCamera.x = player.x;
oCamera.y = player.y;
player.deactivate();
player.dir = global.warp.target_dir;

fade_in(fade_steps);
seq ++;
//instance_activate_object(oCamera);