font = fText;
color = c_white;
choices = [];
x1 = 0;
y1 = 64;
x2 = display_get_gui_width() / 2;
y2 = display_get_gui_height();
cursor = 0;
draw_i = 0;
len = 0;
line_height = 0;
line_no = 0;
configured = false;
active = true;

function configure() {
	if (configured) {
		return;	
	}
	len = array_length(choices);
	draw_set_font(font);
	line_height = string_height("A");
	temp_y = y1 + line_height;
	while(temp_y < y2) {
		line_no ++;
		temp_y += line_height;
	}
	configured = true;
}

function select(isDown) {
	if (len < 1 || !active) {
		return;	
	}
	scr_play_sfx(sfxCursor);
	if (isDown) {
		cursor = (cursor + 1) % len;
	} else {
		if (--cursor < 0) {
			cursor = len - 1;
		}
	}
	if (cursor < draw_i) {
		draw_i = cursor;	
	} else if (cursor >= draw_i + line_no) {
		draw_i = cursor - line_no + 1;
	}
}

function activate() {
	active = true;
}

function deactivate() {
	active = false;	
}