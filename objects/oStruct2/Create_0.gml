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


function initialize() {
	var len = array_length(map);
	for (var i = 0; i < len; i ++) {
		var inst = instance_create_layer(x + map[i]._x, y + map[i]._y, "Instances", map[i].index);
	}
	//instance_destroy();
}