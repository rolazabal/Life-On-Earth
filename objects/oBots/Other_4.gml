if (room == rDesert) {
	global.Interface.Dialogue.flush_diag(FILE_DIAG);	
}

if (room != rTown) {
	exit;	
}

if (!global.Interface.Dialogue.diag_is_loaded(FILE_DIAG)) {
	global.Interface.Dialogue.load_diag(FILE_DIAG);
}

var inv_check = global.Interface.Game.inventory_has_item(global.Items.lost_item);

if (global.data.Cluster.lost_item == noone || item != noone || inv_check != -1) {
	exit;
}

item = instance_create_layer(0, 0, "Instances", oLostItem);
item.place();