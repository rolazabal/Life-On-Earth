var ts = date_current_datetime();

if (date_get_month(ts) != 10 || date_get_day(ts) != 3) { 
	sprite_index = sDorian;
}

dir = global.Directions.S;
active = false;