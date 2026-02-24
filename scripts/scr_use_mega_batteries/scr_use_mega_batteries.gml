function scr_use_mega_batteries() {
	var hp = global.data.Player.hp;
	if (hp < global.data.Player.max_hp) {
		hp += 4;
		scr_play_sfx(sfxPositive);
		global.data.Player.hp = clamp(hp, 0, global.data.Player.max_hp);
		return true;
	} else {
		scr_play_sfx(sfxNegative);
		return false;
	}
}