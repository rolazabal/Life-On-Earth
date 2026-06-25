if (state == States.Appearing) {
	state = States.Active;
	exit;
}

/*
if (index != -1) {
	global.Interface.Bots.remove_instance(bot.name);	
}*/

instance_destroy();