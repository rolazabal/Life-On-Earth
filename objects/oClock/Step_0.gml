var _dlt = delta_time / game_get_speed(gamespeed_microseconds);
var DELTA_SYNC_THRES = 3;


if (_dlt > DELTA_SYNC_THRES) {
	show_debug_message("SYNC");	
}