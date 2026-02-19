new_game = !file_exists(SAVE_FILE);

options = (new_game ?
	["New game", "Guide"]
: 
	["Continue", "Guide", "Reset"]
);

States = {
	Select: 0,
	Reset: 1,
};
state = States.Select;

c_x1 = 0;
c_y1 = 64;
c_x2 = display_get_gui_width() / 4;
c_y2 = display_get_gui_height();

c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, options);