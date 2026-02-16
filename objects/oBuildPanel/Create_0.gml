room_persistent = true;
room_goto(rTown);
cursor = noone;

function _delete() {
	ds_queue_enqueue(oShopMenu.basura, self);	
}