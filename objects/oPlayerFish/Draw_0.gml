if (!complete) {
	var frames = (animation._end - animation.start) + 1;
	
	var division = animation.steps / frames;
	
	image_index = animation.start + (frames - ceil(alarm[0] / division));
}

draw_self();