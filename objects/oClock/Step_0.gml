if (global.DEMO) {
	exit;	
}

var _dlt = delta_time / game_get_speed(gamespeed_microseconds);
var DELTA_SYNC_THRES = 60;


if (_dlt > DELTA_SYNC_THRES) {
	sync_clock();
}