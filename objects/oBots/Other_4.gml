if (room != rTown) {
	exit;	
}

var inv_check = global.Interface.Game.inventory_has_item(global.Items.lost_item);

if (global.data.Cluster.lost_item == noone || item != noone || inv_check != -1) {
	exit;
}

item = instance_create_layer(0, 0, "Instances", oLostItem);
item.place();