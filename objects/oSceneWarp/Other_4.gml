var player = instance_create_layer(warp_obj.target_x, warp_obj.target_y, "Instances", oPlayer);
global.Interface.Camera.find_target();
player.deactivate();
player.dir = warp_obj.target_dir;

fade_in(fade_steps);
seq ++;