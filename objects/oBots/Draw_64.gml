if (!global.debug || room != rTown) {
	exit;	
}

draw_set_font(fSmallText);
draw_set_color(c_green);

draw_text(168, 168, string(morale));
draw_text(168, 182, string(morale_allowance));

/*
var text_y = 20;
draw_text(168, text_y, string(morale));

var len = array_length(global.data.Cluster.bots);
var space = 12;
for (var i = 0; i < len; i ++) {
	var ref = global.data.Cluster.bots[i];
	draw_text(0, text_y + space * i, ref.bot.name + " " + string(ref.active));
}
draw_set_color(c_red);
len = array_length(global.data.Cluster.grave);
for (var i = 0; i < len; i ++) {
	var ref = global.data.Cluster.grave[i];
	draw_text(128, text_y + space * i, ref.bot.name);
}

len = array_length(instances);
for (var i = 0; i < len; i ++) {
	//if (!instance_exists(instances[i])) {
	//	continue;	
	//}
	draw_text(96, text_y + space * i, instances[i].name);	
}
