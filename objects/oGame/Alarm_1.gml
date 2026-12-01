// DEMO ALARM
switch (global.demo_stage) {
	case 1:
		scene_generic(oSceneDemoTimeskip);
	
		global.demo_stage = 2;
		return;
	case 0:
	case 3:
		scene_generic(oSceneDemoEnd);
		return;
}