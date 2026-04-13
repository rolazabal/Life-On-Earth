function scr_use_invisibility_juice(){
	var check = oGame.set_effect(global.Effects.Invisible);
	if (check) {
		scr_play_sfx(sfxUpgrade);	
	}
	return check;
}