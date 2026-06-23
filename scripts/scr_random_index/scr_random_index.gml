function scr_random_index(prob_arr){
		var len = array_length(prob_arr);
		var r = random_range(0, 1);
		var out = len - 1;
		var w_pct = 1 - prob_arr[out];
		// place r inside resource percent 'bucket'
		while (out > 0 && r < w_pct) {
			w_pct -= prob_arr[-- out];
		}
		return out;
}