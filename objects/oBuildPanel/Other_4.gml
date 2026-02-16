if (room == rTown) {
	cursor = instance_create_layer(64, 64, "Instances", oBuildCursor);
	oCamera.set_target(cursor);
} else {
	room_persistent = false;
	_delete();
}