// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 120;
d_box = noone;
cur_room = noone;

function initialize() {
	deac(global.SCENE_UNWANTED_OBJECTS);
	
	fade_out(fade_steps);
	global.Interface.Hud.push();
	
	if (global.bgm_radio != noone) {
		audio_sound_gain(global.bgm_radio, 0, 1000);	
	}
	
	cur_room = room;
	
	global.demo_stage = 3;
	global.Interface.Game.alarm[1] = 0;
	
	active = true;
}

function do_timeskip() {
	with (global.Interface.Clock) {
		global.data.Cluster.battery.charge = global.data.Cluster.battery.max_charge;
		
		var minute_diff = day_mins - global.clock_vars.minutes;
		process_energy(minute_diff);
				
		// set time and process events
		global.clock_vars.minutes = day_mins;
				
		process_events();
		
		repeat (4) {
			global.data.Time.days_passed ++;
			global.Interface.Bots.death();
			init_day(true);
			process_energy(day_mins);
		}
			
		// panels
		var len = array_length(global.data.Cluster.panels);
		
		for (var i = 0; i < len; i ++) {
			global.data.Cluster.panels[i].type ++;
			global.data.Cluster.panels[i].efficiency = 100;
		}
		
		repeat (3) {
			global.data.Time.days_passed ++;
			global.Interface.Bots.death();
			init_day(true);
			process_energy(day_mins);
		}
		
		for (var i = 0; i < len; i ++) {
			global.data.Cluster.panels[i].efficiency = 100;
		}
		
		// progress values
		global.data.Progress.dorian_upgrades = 1;
		global.data.Shop.accumulation += global.LINN_LEVEL_THRES[0];
		
		global.data.Progress.treasure[0] = 2;
		global.data.Progress.treasure[1] = 2;
		
		global.data.Resources.metal *= 10;
		global.data.Resources.plastic *= 10;
		global.data.Resources.rock *= 10;
		
		global.data.Player.hp = global.data.Player.max_hp;
		
		global.Interface.Game.inventory_add_item(global.Items.battery, 10);
		global.Interface.Game.inventory_add_item(global.Items.buff_juice, 5);
		global.Interface.Game.inventory_add_item(global.Items.invisibility_juice, 2);
		global.Interface.Game.inventory_add_item(global.Items.bread_crumbs, 3);
		global.Interface.Game.inventory_add_item(global.Items.attract_juice, 3);
				
		global.data.Time.days_passed ++;
		init_day(false);
		
		global.Interface.Desert.clear();
		
		sync_clock();
		
		global.week_day ++;
	}
}