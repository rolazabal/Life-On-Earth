if (global.b_press) {
	oCamera.set_target(oPlayer);
	instance_destroy(cursor);
	room_goto(rWorkshop);
}