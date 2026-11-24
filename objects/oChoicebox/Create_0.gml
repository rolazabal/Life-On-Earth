font = fText;
color = c_white;
choices = [];
x1 = 0;
y1 = 0;
x2 = 0;
y2 = 0;
cursor = 0;
draw_i = 0;
len = 0;
line_height = 0;
line_no = 0;
active = true;
spr_cursor = sCursor;
cursor_width = sprite_get_width(spr_cursor);

held = 0;

parent = noone;

held_ctr = 0;

function initialize() {
	len = array_length(choices);
	draw_set_font(font);
	line_height = string_height("A");
	
	if (y2 == 0) {
		y2 = y1 + (len + .5) * line_height;
	}
	
	temp_y = y1 + line_height;
	while(temp_y < y2) {
		line_no ++;
		temp_y += line_height;
	}
}

function select(isDown, isSafe) {
	if (len < 1 || !active) {
		return;	
	}
	
	var n = cursor;
	
	if (isDown) {
		n += 1;	
	} else {
		n -= 1;
	}
	
	if (n < 0) {
		if (isSafe) {
			return;	
		}
		n = len - 1;	
	}
	
	if (n > len - 1) {
		if (isSafe) {
			return;	
		}
		n = 0;	
	}
	
	scr_play_sfx(sfxCursor);
	
	cursor = n;
	
	if (cursor < draw_i) {
		draw_i = cursor;	
	} else if (cursor >= draw_i + line_no) {
		draw_i = cursor - line_no + 1;
	}
	
	if (instance_exists(parent)) {
		parent.choice_update();	
	}
}

function activate() {
	active = true;
}

function deactivate() {
	active = false;
	held_ctr = 0;
}