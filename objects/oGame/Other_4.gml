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
		handle_panels();
		if (array_length(global.data.Cluster.bots) < 1) {
			scr_play_bgm(ambEerie);
			exit;
		}
		scr_play_bgm(bgmTown);
		if (!global.data.Progress.arrival) {
			//global.Interface.Bots.hide();
			//scene_generic(oSceneTutorial);
		}
		break;
	case rWorkshop:
		global.Interface.Camera.set_shader(false);
		if (array_length(global.data.Cluster.bots) < 1) {
			with (oDorian) {
				instance_destroy();	
			}
			with (oSignInvisible) {
				instance_destroy();	
			}
			exit;
		}
		scr_play_bgm(bgmShop);
		break;
	case rDesert:
		global.Interface.Camera.enable_culling();
		global.Interface.Camera.set_shader(true);
		scr_play_ambience(ambWind);
		play_hourly_bgm();
		global.Interface.Desert.generate();
		break;
	case rHouse1:
		global.Interface.Camera.set_shader(false);
		if (array_length(global.data.Cluster.bots) < 1) {
			with (oLinn) {
				instance_destroy();	
			}
			exit;
		}
		scr_play_bgm(bgmLinn1);
		break;
	case rHouse2:
		global.Interface.Camera.set_shader(false);
		if (array_length(global.data.Cluster.bots) < 1) {
			with (oLinn) {
				instance_destroy();	
			}
			exit;
		}
		scr_play_bgm(bgmLinn2);
		break;
	case rHouse3:
		global.Interface.Camera.set_shader(false);
		if (array_length(global.data.Cluster.bots) < 1) {
			with (oLinn) {
				instance_destroy();	
			}
			exit;
		}
		scr_play_bgm(bgmLinn3);
		break;
	case rHQ:
		global.Interface.Camera.set_shader(false);
		if (array_length(global.data.Cluster.bots) < 1) {
			with (oSkipp) {
				instance_destroy();	
			}
			with (oSignInvisible) {
				instance_destroy();	
			}
			exit;
		}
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
		global.Interface.Camera.set_shader(true);
		scr_play_ambience(ambWater);
		break;
}