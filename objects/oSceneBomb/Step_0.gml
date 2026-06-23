if (!active) {
	exit;	
}

// explode
with (oResource) {
	var dist = point_distance(x, y, oPlayer.x, oPlayer.y);
	if (dist < oSceneBomb.bomb_radius) {
		hit(get_hp());
	}
}

//oPlayer.activate();
			
//reac(unwanted);
			
end_cutscene();
