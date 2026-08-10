m_key = keyboard_check_pressed(ord("M"));
a_key = keyboard_check_pressed(ord("A"));
d_key = keyboard_check_pressed(ord("D"));
t_key = keyboard_check_pressed(ord("T"));

if (m_key) {
	map();
	exit;
}

if (a_key) {
	if (room == rStructure1) {
		room_goto(room_last);
		exit;
	}
	
	room_goto_previous();
	exit;
}

if (d_key) {
	if (room == room_last) {
		room_goto(rStructure1);
		exit;
	}	
	
	room_goto_next();
	exit;
}

if (t_key) {
	global.data.Progress.has_sword = false;
	
	instance_destroy();
	
	room_goto(rTitle);
	exit;
}