if (!active) {
	exit;	
}

// check for inputs
if (global.down_press || global.up_press) {
	held_ctr = 1;
	
	select(global.down_press, false);
	held = global.up_press;
	//alarm[0] = global.held_initial_steps;
}



if (held_ctr > 0) {
	if (global.v_in == 0) {
		held_ctr = 0;	
	} else if ((held && global.v_in == 1) || (!held && global.v_in == -1)) {
		held_ctr = 1;
	} else {
		if (held_ctr == global.held_initial_steps || held_ctr == global.held_initial_steps + global.held_steps) {
			select((global.v_in == 1), true);
			
			if (held_ctr != global.held_initial_steps) {
				held_ctr = global.held_initial_steps;
			}
		}
		
		held_ctr ++;
	}
}