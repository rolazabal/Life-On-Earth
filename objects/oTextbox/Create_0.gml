// properties
control = false;
silent = false;
font = fText;
base_color = c_white;
complete = false;
terminated = false;

// rendering
t_arr = [];
t_len = 0;
draw_i = -1;
h_lim = 0;
v_lim = 0;
x_margin = 6;
y_margin = 2;

// text effects
angle = 0;
Effects = {
	Normal: 0,
	Shake: 1,
	Sine: 2,
};
effect = Effects.Shake;

cursor_width = sprite_get_width(sCursor) / 2;

function format(text, _spd) {
	var input_len = string_length(text);
	if (input_len < 1) {
		return false;	
	}
	var pause_spd = _spd * 5;
	depth = -1;
	var cur_color = base_color;
	var cur_word = 0; // keep track of last word start index
	var carry = 0; // indicates new word has started
	line = 0;
	line_x = x + x_margin;
	line_y = y + y_margin;
	draw_set_font(font);
	row_height = string_height("A");
	// helper, returns false if the new line does not fit the textbox size
	var new_line = function(text) {
		line_y += row_height;
		if (v_lim - y_margin < line_y + row_height) {
			show_debug_message(string(object_index) + " warning: line \"" + text + "\" extends beyond vertical limit!");
			return false;
		}
		line_x = x + x_margin;
		line ++;
		return true;
	}
	// iterate through each character of input
	for (var i = 1; i <= input_len; i ++) {
		var c = string_char_at(text, i);
		if (c != "^" && c != "{" && c != "}" && c != "\n") {
			// current character at t_len should be printed
			var char_data = {
				char: c,
				color: cur_color,
				spd: _spd,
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
				// skip text wrapping for spaces
				carry = 1;
				continue;
			} else if (carry) {
				cur_word = t_len - 1;
				carry = 0;
			}
			// check for text wrapping
			if (h_lim - x_margin < line_x) {
				if (!new_line(text)) {
					return true;	
				}
				// move all characters in current word to new line
				for (var j = cur_word; j < t_len; j ++) {
					t_arr[j]._x = line_x;
					t_arr[j]._y = line_y;
					t_arr[j].line = line;
					line_x += t_arr[j].width;
				}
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
	return true;
}

function skip() {
	draw_i = t_len - 1;		
}

function initialize(str, spd, text_effect, isSilent, controllable) {
	if (!format(str, spd)) {
		complete = true;
		terminated = true;
		return;
	}
	effect = text_effect;
	silent = isSilent;
	control = controllable;
	alarm[0] = t_arr[++draw_i].spd;
}