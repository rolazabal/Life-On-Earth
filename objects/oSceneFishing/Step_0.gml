if (!active) {
	exit;
}

switch(state) {
	case States.consent:
		switch(seq) {
			case 0:
				if (t_box.complete) {
					if (!instance_exists(c_box)) {
						c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, options);
					} else if (c_box.active) {
						if (global.b_press) {
							c_box.cursor = 1;
							global.a_press = true;
						}
						if (global.a_press) {
							c_box.deactivate();
							instance_destroy(t_box);
							if (c_box.cursor == 1) {
								t_box = scr_text(t_x1, t_y1, c_x2, t_y2, goodbye_text, text_spd, text_effect, false, true);
								state = States.bye;
							} else {
								t_box = noone;
								fade_out(fade_steps);
								seq ++;
							}
							instance_destroy(c_box);
							c_box = noone;
						}
					}
				}
				break;
			case 1:
				if (effect_time < 0) {
					if (global.data.Settings.bgm) {
						scr_play_bgm(global.cur_bgm);
						audio_stop_sound(global.cur_bgm);
						
						radio = audio_play_sound(bgmFish, 0, true);	
					}
					
					instance_deactivate_object(oPlayer);
					instance_deactivate_object(target_npc);
					
					fade_in(fade_steps);
					
					fisher = instance_create_layer(fisher_x, fisher_y, "Instances", oPlayerFish);
					fisher.do_anim(fisher.Animations.cast);
					
					global.Interface.Camera.set_target(fisher);
					global.Interface.Camera.find_target();
					
					seq = 0;
					
					state = States.game;
				}
				break;
		}
		break;
	case States.game:
		switch(seq) {
			case 0:
				if (fisher.complete) {
					fisher.do_anim(fisher.Animations.idle1);
					
					seq ++;
				}
				break;
			case 1:
				if (draw_y != button_gui_y) {
					draw_y = lerp(draw_y, button_gui_y, button_gui_lerp);
					break;
				}
				
				init_game();
				
				seq ++;
				break;
			case 2:
				if (fisher.complete) {
					var pct = run_time / level.total_time;
					
					fisher.do_anim((pct < .6) ? fisher.Animations.idle1 : fisher.Animations.idle2);	
				}
			
				if (track_pos == -1) {
					break;	
				}

				for (var i = 0; track_pos < level.track_len && !was_hit && i < b_len; i ++) {
					var cur = buttons[i];
					was_hit = (level.track[track_pos].index == i && global[$ cur.key_press]);
					if (was_hit) {
						award_points();
						fisher.do_anim(fisher.Animations.yank);
					}
				}
				break;
			case 3:
				if (draw_y != 0) {
					draw_y = lerp(draw_y, -buttons[1]._y - 16, button_gui_lerp);	
				}
				
				if (fisher.complete) {
					audio_stop_sound(radio);
					
					var pct = points / (level.track_len * Awards.perfect.amt);
					
					var item = get_prize(pct);
					
					global.Interface.Game.inventory_add_item(item, 1);
					
					t_box = scr_text(t_x1, t_y1, c_x2, t_y2, "You reeled in " + item.name + "!", 2, 2, false, true);
					
					state = States.done;
					seq = 0;
				}
				break;
		}
		
		// displace messages
		var m_len = array_length(messages);
		var i = 0;
		while (i < m_len) {
			var cur = messages[i];
	
			cur.yspd += grav;
	
			cur._x += cur.xspd;
			cur._y += cur.yspd;
	
			if (cur._y > global.gHeight) {
				array_delete(messages, i, 1);
				m_len --;
			} else {
				i ++;	
			}
		}
		break;
	case States.done:
		switch(seq) {
			case 0:
				if (t_box.complete && global.a_press) {
					instance_destroy(t_box);
					
					fade_out(fade_steps);
					
					seq ++;
				}
				break;
			case 1:
				if (effect_time < 0) {
					instance_activate_object(oPlayer);
					instance_activate_object(target_npc);
					
					target_npc.activate();
		
					global.Interface.Camera.set_target(oPlayer);
					global.Interface.Camera.find_target();
					
					instance_destroy(fisher);
					
					fade_in(fade_steps);
					
					seq ++;
				}
				break;
			case 2:
				if (effect_time < 0) {
					global.data.Progress.fish_count ++;
					
					reac([oPlayer]);	
					end_cutscene();
				}
				break;
		}
		break;
	case States.bye:
		if (t_box.complete && global.a_press) {
			instance_destroy(t_box);
			
			instance_activate_object(oPlayer);
		
			reac([oPlayer, target_npc]);
		
			global.Interface.Camera.set_target(oPlayer);
			global.Interface.Camera.find_target();
	
			end_cutscene();
			
			global.a_press = false;
		}
		break;
}