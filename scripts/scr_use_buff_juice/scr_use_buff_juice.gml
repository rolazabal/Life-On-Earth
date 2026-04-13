function scr_use_buff_juice(){
	var check = oGame.set_effect(global.Effects.Buff);
	if (check) {
		scr_play_sfx(sfxUpgrade);	
	}
	return check;
}