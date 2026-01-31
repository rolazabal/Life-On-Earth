if (active && distance > 0) {
	distance -= apply_spd(spd, dir);
} else {
	distance = 0;
}