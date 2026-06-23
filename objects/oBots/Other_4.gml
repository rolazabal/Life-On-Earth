if (room != rTown) {
	exit;	
}

var check = array_get_index(global.data.Inventory, global.Items.lost_item);

if (global.data.Cluster.lost_item == noone || item != noone || check != -1) {
	exit;
}

item = instance_create_layer(0, 0, "Instances", oLostItem);
item.place();

global.Items.lost_item.description = string_replace_all(lost_item_description, "%", global.data.Cluster.lost_item);