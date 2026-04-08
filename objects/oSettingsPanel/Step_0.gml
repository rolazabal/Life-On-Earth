if (global.up_press) {
	c_box.select(false);
}
if (global.down_press) {
	c_box.select(true);
}
if (global.a_press) {
	toggles[c_box.cursor]();
	update_choices();
}