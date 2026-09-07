if (sync && !os_is_paused()) {
	show_debug_message("sync triggered");
	sync_clock();
	
	sync = false;
}

if (os_is_paused()) {
	sync = true;	
}