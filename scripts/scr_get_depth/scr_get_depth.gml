// https://forum.gamemaker.io/index.php?members/donk.55165/
function scr_get_depth(layer_str){
	_layer = layer_get_id(layer_str);
	max_depth = layer_get_depth(_layer) + 100;
	return max_depth + (-y / room_height * 100);
}