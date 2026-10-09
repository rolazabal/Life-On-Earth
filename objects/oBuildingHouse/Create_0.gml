WARP_X = 32;
WARP_Y = 32;
LEVELS = [100, 1000];
LEVEL_NO = 2;
WARPS = [
	{_room: rHouse1, _x: 240, _y: 256},
	{_room: rHouse2, _x: 240, _y: 256},
	{_room: rHouse3, _x: 240, _y: 256},
];

warp = instance_create_layer(x + WARP_X, y + WARP_Y, "Instances", oDoor);
warp.target_room = WARPS[0]._room;
warp.target_x = WARPS[0]._x;
warp.target_y = WARPS[0]._y;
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
	
	warp.target_room = WARPS[i]._room;
	warp.target_x = WARPS[i]._x;
	warp.target_y = WARPS[i]._y;
	
	level = i;
}