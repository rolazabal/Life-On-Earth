new_game = !file_exists(SAVE_FILE);

options = (new_game ?
	["Start demo", "Guide (does nothing)"]
: 
	["Continue", "Guide", "New game"]
);

States = {
	Select: 0,
	Reset: 1,
	Guide: 2,
};
state = States.Select;

c_x1 = 0;
c_y1 = 64;
c_x2 = display_get_gui_width() / 4;
c_y2 = display_get_gui_height();

confirm_choices = ["Delete all data", "Nevermind"];

confirm_box_width = c_x2;
confirm_box_height = c_y1 * 2;

c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, options);
c_box2 = noone;