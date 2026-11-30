function scr_read_json_data(filename){
	var json_string = "";
	
	var file = file_text_open_read(filename);
	
	while (!file_text_eof(file)) {
		json_string += file_text_readln(file);
	}
	
	file_text_close(file);
	
	return json_parse(json_string);
}