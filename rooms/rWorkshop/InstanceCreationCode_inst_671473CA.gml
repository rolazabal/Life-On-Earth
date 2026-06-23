function talk() {
	if (global.data.Progress.dorian_intro) {
		scene_generic(oSceneShop);
	} else {
		global.data.Progress.dorian_intro = true;
		scene_dialogue(
		[
			["Hey,^ a new robot!^ My name's Dorian,^ I'm a mechanic.^ My passion is turning rocks, metals, and plastics into useful contraptions.", 2, 0],
			["Speaking of which,^ do you have any?^ I can use them to build,^ repair,^ and upgrade solar panels!", 2, 0],
			["Be warned,^ it takes time to build and upgrade solar panels,^ so don't get mad when I tell you to check back the next day!^ Patience is key...", 2, 0]
		], noone);
		scene_generic(oSceneShop);
	}
}