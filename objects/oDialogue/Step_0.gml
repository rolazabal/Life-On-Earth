if ((auto && t_box.complete) || t_box.terminated) {
	ds_queue_enqueue(basura, t_box);
	show_next_box();
}

clear_basura();