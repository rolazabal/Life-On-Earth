if ((global.data.Shop.open && !warp.locked) || (!global.data.Shop.open && warp.locked)) {
	exit;
}

warp.locked = !warp.locked;