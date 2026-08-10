function scr_use_ultra_batteries() {
	var hp = global.data.Player.hp;
	if (hp < global.data.Player.max_hp) {
		hp += 6;
		scr_play_sfx(sfxPositive);
		global.data.Player.hp = clamp(hp, 0, global.data.Player.max_hp);
		return true;
	}
	return false;
}