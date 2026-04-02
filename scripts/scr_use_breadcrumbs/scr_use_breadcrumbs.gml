function scr_use_breadcrumbs(){
	if (room != rDesert || !instance_exists(oMenu)) {
		return false;	
	}
	scene_generic(oSceneBreadcrumbs);
	oMenu.kill();
	return true;
}