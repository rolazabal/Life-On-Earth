event_inherited();

patt = Patterns.Coffee;

t_x = 0;
t_y = 0;

function update_target() {
	if (instance_exists(oPlayer)) {
		t_x = oPlayer.x;
		t_y = oPlayer.y;
	}
}

update_target();