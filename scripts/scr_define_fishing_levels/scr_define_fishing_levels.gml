function scr_define_fishing_levels(){
	// easy
	var lev = new_level();
	level_add_input(lev, 50, 0);
	level_add_input(lev, 50, 0);
	level_add_input(lev, 50, 1);
	level_add_input(lev, 50, 1);
	level_add_input(lev, 50, 2);
	level_add_input(lev, 50, 2);
	level_add_input(lev, 50, 3);
	level_add_input(lev, 50, 3);
	level_add_input(lev, 50, 0);
	level_add_input(lev, 50, 0);
	level_add_input(lev, 50, 1);
	level_add_input(lev, 50, 2);
	level_add_input(lev, 50, 3);
	level_add_input(lev, 50, 0);
	level_add_input(lev, 50, 1);
	level_add_input(lev, 50, 2);
	level_add_input(lev, 50, 3);
	level_add_input(lev, 50, 3);

	array_push(DIFFICULTIES[0].LEVELS, lev);
	
	lev = new_level();
	level_add_input(lev, 50, 0);
	level_add_input(lev, 50, 3);
	level_add_input(lev, 50, 0);
	level_add_input(lev, 30, 0);
	level_add_input(lev, 50, 3);
	level_add_input(lev, 50, 0);
	level_add_input(lev, 50, 3);
	level_add_input(lev, 30, 3);
	level_add_input(lev, 50, 1);
	level_add_input(lev, 50, 2);
	level_add_input(lev, 50, 1);
	level_add_input(lev, 30, 1);
	level_add_input(lev, 50, 2);
	level_add_input(lev, 50, 1);
	level_add_input(lev, 50, 2);
	level_add_input(lev, 30, 2);
	
	array_push(DIFFICULTIES[0].LEVELS, lev);
	
	lev = new_level();
	level_add_input(lev, 50, 0);
	level_add_input(lev, 50, 0);
	level_add_input(lev, 30, 0);
	level_add_input(lev, 30, 1);
	level_add_input(lev, 30, 2);
	level_add_input(lev, 30, 3);
	level_add_input(lev, 50, 3);
	level_add_input(lev, 50, 3);
	level_add_input(lev, 30, 3);
	level_add_input(lev, 30, 2);
	level_add_input(lev, 30, 1);
	level_add_input(lev, 30, 0);
	
	array_push(DIFFICULTIES[0].LEVELS, lev);
	
	// medium
	lev = new_level();
	level_add_input(lev, 30, 0);
	level_add_input(lev, 30, 3);
	level_add_input(lev, 30, 0);
	level_add_input(lev, 10, 0);
	level_add_input(lev, 30, 3);
	level_add_input(lev, 30, 0);
	level_add_input(lev, 30, 3);
	level_add_input(lev, 10, 3);
	level_add_input(lev, 30, 1);
	level_add_input(lev, 30, 2);
	level_add_input(lev, 30, 1);
	level_add_input(lev, 10, 1);
	level_add_input(lev, 30, 2);
	level_add_input(lev, 30, 1);
	level_add_input(lev, 30, 2);
	level_add_input(lev, 10, 2);
	
	array_push(DIFFICULTIES[1].LEVELS, lev);
	
	// hard
	lev = new_level();
	level_add_input(lev, 20, 0);
	level_add_input(lev, 20, 3);
	level_add_input(lev, 20, 0);
	level_add_input(lev, 5, 0);
	level_add_input(lev, 20, 3);
	level_add_input(lev, 20, 0);
	level_add_input(lev, 20, 3);
	level_add_input(lev, 5, 3);
	level_add_input(lev, 20, 1);
	level_add_input(lev, 20, 2);
	level_add_input(lev, 20, 1);
	level_add_input(lev, 5, 1);
	level_add_input(lev, 20, 2);
	level_add_input(lev, 20, 1);
	level_add_input(lev, 20, 2);
	level_add_input(lev, 5, 2);
	
	array_push(DIFFICULTIES[2].LEVELS, lev);
}