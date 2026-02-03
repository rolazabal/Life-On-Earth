switch(room) {
	case rTown:
		scr_play_bgm(bgmTown);
		handle_bots();
		break;
	case rShop:
		scr_play_bgm(bgmLoop1);
		break;
	case rDesert:
		play_hourly_bgm();
		var diff = global.data.Time.days_passed - global.data.Desert.day;
		if (diff > 6) {
			oDesert.clear();
			global.data.Desert.seed = random(10000);
			global.data.Desert.day = global.data.Time.days_passed;
		}
		oDesert.generate(global.data.Desert.seed);
		break;
}