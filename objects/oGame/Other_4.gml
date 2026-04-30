audio_stop_sound(global.cur_amb);
global.cur_amb = -1;

switch(room) {
	case rTitle:
		global.Interface.Camera.set_shader(false);
		scr_play_bgm(bgmTitle);
		break;
	case rTown:
		global.Interface.Camera.disable_culling();
		global.Interface.Camera.set_shader(true);
		scr_play_bgm(bgmTown);
		handle_panels();
		if (!global.data.Progress.arrival) {
			global.Interface.Bots.hide();
			scene_generic(oSceneTutorial);
		}
		break;
	case rWorkshop:
		if (array_length(global.data.Cluster.bots) < 1) {
			with (oCharPath) {
				instance_destroy();	
			}
		}
		global.Interface.Camera.set_shader(false);
		scr_play_bgm(bgmShop);
		break;
	case rDesert:
		global.Interface.Camera.enable_culling();
		global.Interface.Camera.set_shader(true);
		scr_play_ambience(ambWind);
		play_hourly_bgm();
		global.Interface.Desert.generate();
		break;
	case rHouse:
		if (array_length(global.data.Cluster.bots) < 1) {
			with (oCharMovement) {
				instance_destroy();	
			}
		}
		global.Interface.Camera.set_shader(false);
		scr_play_bgm(bgmHouse);
		break;
	case rHQ:
		if (array_length(global.data.Cluster.bots) < 1) {
			with (oSkipp) {
				instance_destroy();	
			}
		}
		global.Interface.Camera.set_shader(false);
		scr_play_bgm(bgmTreasure);
		break;
	case rCemetery:
		global.Interface.Camera.set_shader(true);
		scr_play_bgm(bgmTown2);
		break;
	case rLanding:
		global.Interface.Camera.set_shader(true);
		audio_stop_sound(bgmTown);
		scr_play_ambience(ambWind);
		break;
	case rCredits:
		global.Interface.Camera.set_shader(false);
		global.Interface.Camera.disable_culling();
		global.Interface.Camera.set_target(oCredits);
		global.Interface.Hud.hide();
		scr_play_bgm(bgmWin);
		break;
	case rLagoon:
		scr_play_ambience(ambWind);
	default:
		global.Interface.Camera.set_shader(true);
}