exit;

if (room != rTown) {
	exit;	
}

draw_set_font(fSmallText);
draw_set_color(c_green);
var len = array_length(global.data.Cluster.bots);
var text_y = 20;
var space = 12;
for (var i = 0; i < len; i ++) {
	var ref = global.data.Cluster.bots[i];
	draw_text(0, text_y + space * i, ref.bot.name + " " + string(ref.active));
}
draw_set_color(c_red);
len = array_length(global.data.Cluster.grave);
for (var i = 0; i < len; i ++) {
	var ref = global.data.Cluster.grave[i];
	//draw_text(128, text_y + space * i, ref.bot.name);
}
/*
len = array_length(instances);
for (var i = 0; i < len; i ++) {
	//if (!instance_exists(instances[i])) {
	//	continue;	
	//}
	draw_text(96, text_y + space * i, instances[i].name);	
}
/*
len = array_length(trash);
for (var i = 0; i < len; i ++) {
	//if (!instance_exists(instances[i])) {
	//	continue;	
	//}
	draw_text(128, text_y + space * i, string(trash[i]) + " " + string(instance_exists(trash[i])));	
}
*/