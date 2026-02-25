// map of objects
map = [];

function add_obj(_x, _y, index) {
	var object = {
		index: index,
		_x: _x,
		_y: _y,
	};
	array_push(map, object);
}

add_obj(32 * 3, 0, oPillar);
add_obj(32 * 5, 0, oPillar);
add_obj(32 * 2, 32 * 2, oPillar);
add_obj(32 * 6, 32 * 2, oPillar);
add_obj(0, 32 * 3, oPillar);
add_obj(32 * 8, 32 * 3, oPillar);
add_obj(32 * 4, 32 * 4, oSign);
add_obj(0, 32 * 5, oPillar);
add_obj(32 * 8, 32 * 5, oPillar);
add_obj(32 * 2, 32 * 6, oPillar);
add_obj(32 * 6, 32 * 6, oPillar);
add_obj(32 * 3, 32 * 8, oPillar);
add_obj(32 * 5, 32 * 8, oPillar);

function initialize() {
	var len = array_length(map);
	for (var i = 0; i < len; i ++) {
		var inst = instance_create_layer(x + map[i]._x, y + map[i]._y, "Instances", map[i].index);	
		if (map[i].index == oSign) {
			inst.dialogue = [["This is a strange ruin.", 2, 0]];
		}
	}
	instance_destroy();
}