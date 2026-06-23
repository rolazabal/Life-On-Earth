complete = (draw_i == t_len - 1);

if (complete) {
	exit;	
}

alarm[0] = t_arr[++draw_i].spd;

if (!silent && string_pos(" ", t_arr[draw_i].char) == 0) {
	scr_play_sfx(sfxCursor);
}