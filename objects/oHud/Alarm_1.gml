demo_timer --;
if (demo_timer < 1) {
	scene_generic(oSceneDemoEnd, PRIORITY.HIGH);
	exit;	
}
alarm[1] = timer_steps;