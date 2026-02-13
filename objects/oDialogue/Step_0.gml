if (!instance_exists(t_box)) {
	if (line_index == -1) {
		lines_length = array_length(lines);	
	}
	if (++line_index < lines_length) {
		t_box = scr_text(t_x1, t_y1, t_x2, t_y2, lines[line_index][1], lines[line_index][0], lines[line_index][2]);
	} else {
		instance_destroy();
	}
} else {
	if (!t_box.complete && global.b_press) {
		t_box.skip();	
	}
	if (t_box.complete && global.a_press) {
		//scr_play_sfx(sfx6th);
		instance_destroy(t_box);
	}
}