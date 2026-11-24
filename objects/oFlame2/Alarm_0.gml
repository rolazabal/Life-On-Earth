if (!active) {
	exit;	
}

for (var i = 0; i < row_len && state != States.kb; i ++) {
	var cur = rows[i];
	
	if (cur.active && cur.n_flames < flame_len) {
		cur.n_flames ++;	
	}
}