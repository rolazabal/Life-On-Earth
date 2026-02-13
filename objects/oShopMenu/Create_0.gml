text = "Welcome to my workshop.^ What are you here for?";

options = [
	"Trade items",
	"Build panel",
	"Repair panel",
	"Upgrade panel",
	"Nevermind"
];

t_x1 = 0;
t_y1 = 0;
t_x2 = 0;
t_y2 = 0;

t_box = scr_text(t_x1, t_y1, t_x2, t_y2, 2, text, 0);

c_x1 = 0;
c_y1 = 0;
c_x2 = 0;
c_y2 = 0;

c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, options);