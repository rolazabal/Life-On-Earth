if (!spin) {
	exit;	
}

var row_n = array_length(rows);
for (var i = 0; i < row_n; i ++) {
	if (clockwise) {
		rows[i].dir = (rows[i].dir + .75) % 360;
	} else {
		rows[i].dir = (rows[i].dir - .75) % 360;
	}
}