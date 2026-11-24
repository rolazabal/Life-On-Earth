function scr_use_attract_juice(){
	var check = oGame.set_effect(global.Effects.Magnet);
	if (check) {
		scr_play_sfx(sfxUpgrade);
		scr_play_sfx(sfxEffectStart);	
	}
	return check;
}