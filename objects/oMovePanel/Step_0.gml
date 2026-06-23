switch(state) {
	case States.Select:
		if (global.b_press) {
			return_to_shop();
			exit;
		}
		if (global.right_press) {
			select_next_panel(true);
		}
		if (global.left_press) {
			select_next_panel(false);
		}
		if (global.a_press) {
			state = States.Place;
			var panel = panels[panel_index]._id;
			instance_deactivate_object(panel);
			cursor = instance_create_layer(panel.x, panel.y, "Instances", oBuildCursor);
			cursor.initialize(global.data.Cluster.panels[panel.index].type, panel.image_index);
			global.Interface.Camera.set_target(cursor);
			global.Interface.Hud.display_tip(place_tip);
		}
		break;
	case States.Place:
		if (global.a_press) {
			if (cursor.buildable) {
				scr_play_sfx(sfxPlace);
				var panel = panels[panel_index]._id;
				panel.x = cursor.x;
				panel.y = cursor.y;
				panels[panel_index]._x = panel.x;
				panels[panel_index]._y = panel.y;
				instance_activate_object(panels[panel_index]._id);
				global.Interface.Camera.set_target(panels[panel_index]._id);
				ds_queue_enqueue(oShopMenu.basura, cursor);
				state = States.Select;
				global.Interface.Hud.display_tip(select_tip);
			} else {
				scr_play_sfx(sfxNegative);	
			}
			exit;
		}
		if (global.b_press) {
			instance_activate_object(panels[panel_index]._id);
			global.Interface.Camera.set_target(panels[panel_index]._id);
			instance_destroy(cursor);
			state = States.Select;
			global.Interface.Hud.display_tip(select_tip);
		}
		break;
	case States.Error:
		if (!instance_exists(t_box)) {
			_delete();	
		}
		break;
	case States.Question:
		if (!instance_exists(t_box)) {
			room_persistent = true;
			room_goto(rTown);
			state = States.Transition;
		}
		break;
}