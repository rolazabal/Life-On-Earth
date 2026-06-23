if (n_flames == 0) {
	exit;
}
// collisions
var _list = ds_list_create();
var x_off = width * n_flames;
if (invert) {
	x_off *= -1;	
}
var num = collision_rectangle_list(x, y, x + x_off, y + height, oPlayer, false, true, _list, false);
for (var i = 0; i < num; i ++) {
	var inst = _list[| i];
	if (inst.object_index == oPlayer) {
		inst.knockback(5, point_direction(x + x_off / 2, y, inst.x, inst.y));
	}
}
ds_list_destroy(_list);