warp_x = 32;
warp_y = 32;

warp = instance_create_layer(x + warp_x, y + warp_y, "Instances", oDoor);
warp.target_room = rHouse;
warp.target_x = 240;
warp.target_y = 256;
warp.target_dir = global.Directions.N;
warp.locked = !global.data.Shop.house_open;

global.Interface.Clock.add_listener(object_index);

function clock_update() {
	warp.locked = !global.data.Shop.house_open;
}