if (global.a_press) {
	toggles[c_box.cursor]();
	scr_write_settings();
	scr_play_sfx(sfxConfirm);
	update_choices();
}