function talk() {
	var text = "";
	if (oClock.net_minute_charge >= 0) {
		text = "{gBattery discharge time: ???";
	} else {
		var left = round(global.data.Cluster.battery.charge / abs(oClock.net_minute_charge));
		var h_comp = floor(left / 60);
		var m_comp = left - h_comp * 60;
		var d_comp = floor(h_comp / 24);
		h_comp = h_comp - d_comp * 24;
		text =  "{gBattery discharge time: " + string(d_comp) + " days, " + string(h_comp) + " hours, " + string(m_comp) + " minutes.";
	}
	scene_dialogue([[text, 2, 0]], noone);
}

pct = global.data.Cluster.battery.charge / global.data.Cluster.battery.max_charge;

function clock_update() {
	pct = global.data.Cluster.battery.charge / global.data.Cluster.battery.max_charge;	
}