if (global.data.Cluster.panels[index].efficiency >= 66) {
	image_index = 0;		
} else if (global.data.Cluster.panels[index].efficiency >= 33) {
	image_index = 1;
} else {
	image_index = 2;
}

draw_self();

draw_set_color(c_white);
draw_set_font(fDebug);
draw_text(x, y - 16, string(global.data.Cluster.panels[index].efficiency));