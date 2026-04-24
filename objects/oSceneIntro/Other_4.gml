instance_create_layer(352, player_y, "Instances", oPlayer);
oPlayer.dir = global.Directions.N;
global.Interface.Camera.set_target(oPlayer);
global.Interface.Camera.find_target();

skipp = instance_create_layer(352, player_y - 32, "Instances", oCharMovement);
skipp.dir = global.Directions.S;