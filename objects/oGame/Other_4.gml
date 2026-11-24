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
		
		if (global.data.Progress.bad_end) {
			scr_play_bgm(ambEerie);
			
			handle_panels();
			
			exit;
		}
		
		scr_play_bgm(bgmTown);
		
		if (global.data.Progress.dorian_intro) {
			scene_generic(oSceneDorianIntro);
			
			method_call(create_solar_panel, DORIAN_INTRO_PANEL);
		}
		
		handle_panels();
		break;
	case rWorkshop:
		global.Interface.Camera.set_shader(false);
		
		if (global.data.Progress.bad_end) {
			with (oCharMovement) {
				instance_destroy();
			}
			
			with (oDorian) {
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
		
		if (!global.data.Progress.bad_end) {
			play_hourly_bgm();
		} else {
			audio_stop_sound(ambEerie);	
		}
		
		global.Interface.Desert.generate();
		break;
	case rHouse1:
		global.Interface.Camera.set_shader(false);

		if (global.data.Progress.bad_end) {
			with (oLinn) {
				instance_destroy();
			}
			
			exit;
		}
		
		with (oLinn) {
			place_bots();	
		}
	
		scr_play_bgm(bgmLinn2);
		break;
	case rHouse2:
		global.Interface.Camera.set_shader(false);
		
		if (global.data.Progress.bad_end) {
			with (oLinn) {
				instance_destroy();
			}
			
			exit;
		}
		
		with (oLinn) {
			place_bots();	
		}
		
		scr_play_bgm(bgmLinn3);
		break;
	case rHouse3:
		global.Interface.Camera.set_shader(false);
		
		if (global.data.Progress.bad_end) {
			with (oLinn) {
				instance_destroy();
			}
			
			exit;
		}
		
		with (oLinn) {
			place_bots();	
		}
		
		scr_play_bgm(bgmHQ);
		break;
	case rHQ:
		global.Interface.Camera.set_shader(false);
		
		if (global.data.Progress.bad_end) {
			with (oSkipp) {
				instance_destroy();	
			}
			
			with (oSignInvisible) {
				instance_destroy();	
			}
			
			exit;
		}
		scr_play_bgm(bgmTreasure);
		//scr_play_bgm(bgmHQ);
		break;
	case rCemetery:
		global.Interface.Camera.set_shader(true);
		
		scr_play_bgm(bgmTown2);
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