auto = false;

basura = ds_queue_create();

lines = [];
len = 0;
index = -1;

t_box = noone;

function show_next_box() {
	index ++;
	if (index > len - 1) {
		instance_destroy();
		return;
	}
	var t_x1 = global.textbox_x1;
	var t_y1 = global.textbox_y1;
	var t_x2 = global.textbox_x2;
	var t_y2 = global.textbox_y2;
	var line = lines[index];
	
	var l_len = array_length(line);
	
	if (l_len != 3) {
		show_debug_message(string(l_len));
		show_debug_message(lines[index][0]);
	}
	
	t_box = scr_text(t_x1, t_y1, t_x2, t_y2, line[0], line[1], line[2], false, !auto);
}

function clear_basura() {
	while(!ds_queue_empty(basura)) {
		var inst = ds_queue_dequeue(basura);
		instance_destroy(inst);
	}
}

function initialize(dialogue) {
	lines = dialogue;
	len = array_length(lines);
	if (len < 1) {
		instance_destroy();
		return;
	}
	show_next_box();
}