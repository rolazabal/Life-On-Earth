STR_TITLE = "Treasure";
FNT_TITLE = fItalyText;
x1 = 0;
y1 = global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

draw_set_font(fText);
height = string_height("A");

locked_desc = "???";

treasures = [];
names = [];

var t_len = array_length(global.data.Progress.treasure);
for (var i = 0; i < t_len; i ++) {	
	if (global.data.Progress.treasure[i] == 0) {
		continue;
	}
	
	var t = global.Treasures[i];
	
	array_push(treasures, t);
	array_push(names, t.name);
}

/*
t_len = array_length(global.data.Progress.locked_treasures);
for (var i = 0; i < t_len; i ++) {
	var t = global.Treasures[global.data.Progress.locked_treasures[i]];
	
	array_push(treasures, t);	
	array_push(names, t.name);
}*/

image_width = sprite_get_width(sTreasures);

t_box_y = global.textbox_y1;
c_box = noone;
t_box = noone;

selected_treasure = noone;

function _delete() {
	ds_queue_enqueue(oMenu.basura, t_box);
	ds_queue_enqueue(oMenu.basura, c_box);
	ds_queue_enqueue(oMenu.basura, self);
}

function update_desc() {
	ds_queue_enqueue(oMenu.basura, t_box);
	
	if (array_length(treasures) == 0) {
		return;	
	}
	
	selected_treasure = treasures[c_box.cursor];
	
	var desc = locked_desc;
	
	if (global.data.Progress.treasure[selected_treasure.slot] == 2) {
		desc = selected_treasure.description;
	}
	
	t_box = scr_text(x1 + image_width, t_box_y, x2, y2, desc, 1, 0, true, false);
}

function choice_update() {
	update_desc();
}