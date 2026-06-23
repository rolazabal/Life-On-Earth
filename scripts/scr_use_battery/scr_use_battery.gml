function scr_use_battery() {
	var hp = global.data.Player.hp;
	if (hp < global.data.Player.max_hp) {
		hp += 1;
		scr_play_sfx(sfxPositive);
		global.data.Player.hp = clamp(hp, 0, global.data.Player.max_hp);
		return true;
	}
	return false;
}