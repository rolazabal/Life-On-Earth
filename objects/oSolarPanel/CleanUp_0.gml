for (var i = 0; i < 3; i ++) {
	if (feet[i] == noone) {
		continue;
	}
	instance_destroy(feet[i]);
}