warp_x = 32;
warp_y = 32;

warp = instance_create_layer(x + warp_x, y + warp_y, "Instances", oDoor);
warp.target_room = rHouse;
warp.target_x = 240;
warp.target_y = 256;
warp.target_dir = global.Directions.N;

global.Interface.Clock.add_listener(object_index);

level = 0;
levels = [500, 1000, 5000, 100000];

function clock_update() {
	warp.locked = !global.data.Cluster.house_open;
}

function update_appearance() {
	var len = array_length(levels);
	
	var i = 0;
	while (i < len) {
		if (global.data.Shop.accumulation < levels[i]) {
			break;	
		}
		
		i ++;
	}
	
	level = i;
}