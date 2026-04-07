warp_x = 32;
warp_y = 64;

warp = instance_create_layer(x + warp_x, y + warp_y, "Instances", oDoor);
warp.target_room = rWorkshop;
warp.target_x = 160;
warp.target_y = 288;
warp.target_dir = global.Directions.N;
warp.locked = !global.data.Shop.open;

global.Interface.Clock.add_listener(object_index);

function clock_update() {
	warp.locked = !global.data.Shop.open;
}