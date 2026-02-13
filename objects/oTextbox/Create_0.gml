// state
complete = false;

// rendering
font = fText;
base_color = c_white;
base_spd = 0;
pause_spd = 0;
input = "";
t_arr = [];
t_len = 0;
draw_i = -1;
h_lim = display_get_gui_width() - 128;
v_lim = display_get_gui_height() - 64;

// text effects
angle = 0;
Effects = {
	Normal: 0,
	Shake: 1,
	Sine: 2,
};
effect = Effects.Shake;

function format(text) {
	var input_len = string_length(text);
	pause_spd = base_spd * 6;
	depth = -1;
	draw_set_font(font);
	var row_height = string_height("A") * 1.25;
	var cur_color = base_color;
	var cur_word = 0; // keep track of word start index
	var carry = 0; // indicates new word
	var line = 0;
	var line_x = x;
	var line_y = y;
	// iterate through each character of input
	for (var i = 1; i <= input_len; i ++) {
		var c = string_char_at(text, i);
		if (c != "^" && c != "{" && c != "}" && c != "\n") {
			// c should be printed
			if (line_x >= h_lim) {
				line_y += row_height;
				if (line_y >= v_lim) {
					show_debug_message("line \"" + text + "\" extends beyond vertical limit!");
					exit;
				}
				line ++;
				line_x = x;
				// move all characters in current word to new line
				for (j = cur_word; j < t_len; j ++) {
					t_arr[j]._x = line_x;
					t_arr[j]._y = line_y;
					t_arr[j].line = line;
					line_x += t_arr[j].width;
				}
			}
			var w = string_width(c);
			array_push(t_arr, {char: c, color: cur_color, spd: base_spd, _x: line_x, _y: line_y, x_off: 0, y_off: 0, width: w, line: line});
			t_len ++;
			line_x += w;
			if (c == " ") {
				carry = 1;
			} else if (carry) {
				cur_word = t_len - 1;
				carry = 0;
			}
		} else {
			// character is format
			switch(c) {
				case "^":
					t_arr[t_len - 1].spd = pause_spd;
					break;
				case "{":
					color_key = string_char_at(text, ++i);
					col = base_color;
					switch (color_key) {
						case "r":
							col = c_red;
							break;
						case "g":
							col = c_green;
							break;
						case "b":
							col = c_blue;
							break;
						case "y":
							col = c_yellow;
							break;
					}
					cur_color = col;
					break;
				case "}":
					cur_color = base_color;
					break;
				case "\n":
					line_y += row_height;
					if (line_y >= v_lim) {
						show_debug_message("line \"" + text + "\" extends beyond vertical limit!");
						exit;	
					}
					line ++;
					line_x = x;
					break;
			}
		}
	}
}
	
function skip() {
	draw_i = t_len - 1;		
}