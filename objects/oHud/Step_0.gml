switch(animation) {
	case Animations.Push:
		y1 -= height / animation_steps;
		break;
	case Animations.Pull:
		y1 += height / animation_steps;
		break;
}