switch(room) {
	case rTitle:
		scr_play_bgm(bgmTitle);
		break;
	case rTown:
		scr_handle_panels();
		scr_play_bgm(bgmTown);
		handle_bots();
		break;
	case rWorkshop:
		scr_play_bgm(bgmShop);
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