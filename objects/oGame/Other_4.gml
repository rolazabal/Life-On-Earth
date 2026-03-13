switch(room) {
	case rTitle:
		global.Interface.Camera.set_shader(false);
		scr_play_bgm(bgmTitle);
		break;
	case rTown:
		global.Interface.Camera.set_shader(true);
		scr_play_bgm(bgmTown);
		handle_panels();
		handle_bots();
		break;
	case rWorkshop:
		global.Interface.Camera.set_shader(false);
		scr_play_bgm(bgmShop);
		break;
	case rDesert:
		global.Interface.Camera.set_shader(true);
		play_hourly_bgm();
		oDesert.generate();
		if (demo_started) {
			exit;	
		}
		scene_generic(oSceneDemoStart, PRIORITY.HIGH);
		break;
	case rShop:
		global.Interface.Camera.set_shader(false);
		scr_play_bgm(bgmHouse);
		break;
	default:
		global.Interface.Camera.set_shader(true);
}