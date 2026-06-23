switch(animation) {
	case Animations.Push:
		y1 -= height / animation_steps;
		break;
	case Animations.Pull:
		y1 += height / animation_steps;
		break;
}

health_warn = (global.data.Player.hp < 2);

if (health_warn && alarm[1] < 0) {
	alarm[1] = 30;
}