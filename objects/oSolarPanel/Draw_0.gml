sprite_index = global.panel_types[global.data.Cluster.panels[index].type].sprite;

if (!global.data.Cluster.panels[index].active) {
	sprite_index = sPanelWork;
}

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