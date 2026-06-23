if (c_box == noone) {
	c_box = scr_choice(x1, y1 + global.Interface.Hud.height, x2, t_box_y, treasure);
	c_box.parent = id;
	update_desc();
}
