draw_self();

for (var i = 0; i < array_length(rows); i ++) {
	var row = rows[i];

	var x_off = lengthdir_x(radius, row.dir);
	var y_off = lengthdir_y(radius, row.dir);
	
	draw_set_color(c_white);
	draw_set_font(fDebug);
	//draw_text(o_x + x_off, o_y + y_off, string(row.n_flames) + ", " + string(alarm[i]));

	var inst = collision_line(o_x, o_y, o_x + x_off, o_y + y_off, oCollisionBox, false, true);
	if (inst != noone && inst.object_index != oPlayer && !object_is_ancestor(inst.object_index, oMaterialParent)) {
		draw_set_color(c_blue);
		//draw_line(o_x, o_y, o_x + x_off, o_y + y_off);
		row.n_flames = 0;
		continue;
	} else if (active && alarm[i] == -1 && row.n_flames < flame_len) {
		alarm[i] = flame_delay;
	}

	for (var j = 0; j < row.n_flames; j++) {
		var length = radius * (1/ flame_len);
		
		var f_x = o_x + lengthdir_x(length + length * j, row.dir);
		var f_y = o_y + lengthdir_y(length + length * j, row.dir);
		
		draw_sprite(sFlame, img + j, f_x - sprite_get_width(sFlame) / 2, f_y - sprite_get_height(sFlame));
		
		if (j == row.n_flames - 1) {
	//draw_set_color(c_red);
			//draw_line(o_x, o_y, f_x, f_y);
			
			if (global.active_effect == global.Effects.HeatResist) {
				continue;
			}
			
			inst = collision_line(o_x, o_y, f_x, f_y, oPlayer, false, true);
			if (inst != noone) {
				oPlayer.knockback(10, point_direction(o_x, o_y, inst.x, inst.y));
			}
		}
	}
}