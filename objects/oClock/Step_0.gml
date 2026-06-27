if (sync) {
	show_debug_message("sync triggered");
	
	sync = false;
}

if (os_is_paused()) {
	sync = true;	
}