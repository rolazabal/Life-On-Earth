if (!active) {
	exit;	
}

if (hp < 1) {
	defeat();
	exit;
}

state = States.Idle;