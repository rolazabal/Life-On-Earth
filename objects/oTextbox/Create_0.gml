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

silent = false;

function format(text) {
	var input_len = string_length(text);
	pause_spd = base_spd * 5;
	depth = -1;
	var cur_color = base_color;
	var cur_word = 0; // keep track of last word start index
	var carry = 0; // indicates new word has started
	line = 0;
	line_x = x;
	line_y = y;
	draw_set_font(font);
	row_height = string_height("A") * 1.25;
	// helper, returns false if the new line does not fit the textbox size
	var new_line = function(text) {
		line_y += row_height;
		if (v_lim < line_y) {
			show_debug_message(string(object_index) + " warning: line \"" + text + "\" extends beyond vertical limit!");
			return false;
		}
		line_x = x;
		line ++;
		return true;
	}
	// iterate through each character of input
	for (var i = 1; i <= input_len; i ++) {
		var c = string_char_at(text, i);
		if (c != "^" && c != "{" && c != "}" && c != "\n") {
			// current character should be printed
			// first check for text wrapping
			if (h_lim < line_x) {
				if (!new_line(text)) {
					return;	
				}
				// move all characters in current word to new line
				for (var j = cur_word; j < t_len; j ++) {
					t_arr[j]._x = line_x;
					t_arr[j]._y = line_y;
					t_arr[j].line = line;
					line_x += t_arr[j].width;
				}
			}
			// add the character
			var char_data = {
				char: c,
				color: cur_color,
				spd: base_spd,
				_x: line_x,
				_y: line_y, 
				x_off: 0,
				y_off: 0, 
				width: string_width(c),
				line: line
			};
			array_push(t_arr, char_data);
			line_x += t_arr[t_len ++].width;
			// check whether this character either ends a word or starts a new one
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
					t_arr[t_len - 1].spd += pause_spd;
					break;
				case "{":
					var color_key = string_char_at(text, ++ i);
					var col = base_color;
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
					if (!new_line(text)) {
						return;	
					}
			}
		}
	}
}
	
function skip() {
	draw_i = t_len - 1;		
}