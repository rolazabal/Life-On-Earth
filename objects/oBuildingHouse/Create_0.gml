WARP_X = 32;
WARP_Y = 32;
LEVELS = [100, 1000];
LEVEL_NO = 2;
TARGET_ROOMS = [rHouse1, rHouse2, rHouse3];

warp = instance_create_layer(x + WARP_X, y + WARP_Y, "Instances", oDoor);
warp.target_room = rHouse1;
warp.target_x = 240;
warp.target_y = 256;
warp.target_dir = global.Directions.N;

global.Interface.Clock.add_listener(object_index);

level = 0;

function clock_update() {
	warp.locked = !global.data.Cluster.house_open;
}

function update_appearance() {
	var i = 0;
	
	while (i < LEVEL_NO) {
		if (global.data.Shop.accumulation < LEVELS[i]) {
			break;	
		}
		
		i ++;
	}
	
	warp.target_room = TARGET_ROOMS[i];
	
	level = i;
}