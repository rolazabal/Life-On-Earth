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
		oDesert.generate();
		break;
}