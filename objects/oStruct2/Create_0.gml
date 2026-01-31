// map of objects
map = [];

function add_obj(_x, _y, index) {
	object = {
		index: index,
		_x: _x,
		_y: _y,
	};
	array_push(map, object);
}

function init() {
	len = array_length(map);
	for (i = 0; i < len; i ++) {
		instance_create_layer(x + map[i]._x, y + map[i]._y, "Instances", map[i].index);	
	}
	//instance_destroy();
}

alarm[0] = 1;