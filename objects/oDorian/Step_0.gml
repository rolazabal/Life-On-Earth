if (!active) {
	exit;	
}
if (distance > 0) {
	distance -= apply_spd(spd, dir);
} else {
	move_char(path[path_i][0], patt.spd, path[path_i][1]);
	path_i = (path_i + 1) % array_length(path);
}