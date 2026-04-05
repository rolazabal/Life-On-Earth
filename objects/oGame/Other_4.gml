switch(room) {
	case rTitle:
		global.Interface.Camera.set_shader(false);
		scr_play_bgm(bgmTitle);
		break;
	case rTown:
		global.Interface.Camera.set_target(oPlayer);
		global.Interface.Camera.disable_culling();
		global.Interface.Camera.set_shader(true);
		scr_play_bgm(bgmTown);
		handle_panels();
		break;
	case rWorkshop:
		global.Interface.Camera.set_shader(false);
		scr_play_bgm(bgmShop);
		break;
	case rDesert:
		global.Interface.Camera.enable_culling();
		global.Interface.Camera.set_shader(true);
		play_hourly_bgm();
		oDesert.generate();
		break;
	case rHouse:
		global.Interface.Camera.set_shader(false);
		scr_play_bgm(bgmHouse);
		break;
	case rHQ:
		global.Interface.Camera.set_shader(false);
		scr_play_bgm(bgmTreasure);
		break;
	case rCemetery:
		global.Interface.Camera.set_shader(true);
		scr_play_bgm(bgmTown2);
	default:
		global.Interface.Camera.set_shader(true);
}