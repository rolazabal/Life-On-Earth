if (global.up_press) {
	c_box.select(false);
}
if (global.down_press) {
	c_box.select(true);
}
if (global.a_press) {
	var index = c_box.cursor;
	toggles[index]();
}