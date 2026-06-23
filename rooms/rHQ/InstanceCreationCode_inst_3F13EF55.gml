function talk() {
	if (!instance_exists(oSkipp)) {
		exit;	
	}
	
	oSkipp.talk();
}