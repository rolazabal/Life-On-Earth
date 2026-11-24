function scr_use_hot_juice(){
	var check = oGame.set_effect(global.Effects.HeatResist);
	if (check) {
		scr_play_sfx(sfxUpgrade);
		scr_play_sfx(sfxEffectStart);
	}
	return check;
}