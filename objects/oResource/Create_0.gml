index = 0;
type = {};

// animation
shake_time = 20;
x_shake = 0;
y_shake = 0;

function initialize() {
	sprite_index = type.sprite;
}

function shake() {
	x_shake = random_range(0, 4);
	y_shake = random_range(0, 4);
}

function get_hp() {
	return global.Interface.Desert.res_dict[index];
}

function hit(points) {
	if (alarm[0] > 0) {
		exit;	
	}
	//instance_create_layer(x, y, "Instances", oImpact);
	yeild = round(random_range(1, 2) * type.yeild * points);
	var c_x = sprite_get_width(type.sprite) / 2;
	var c_y = sprite_get_height(type.sprite) / 2;
	repeat(yeild) {
		instance_create_layer(x + c_x, y + c_y, "Instances", type.material);
	}
	var hp = get_hp() - points;
	if (hp < 1) {
		global.Interface.Desert.res_dict[index] = 0;
		instance_destroy();
	} else {
		global.Interface.Desert.res_dict[index] = hp;
	}
	
	var pitch = 1;
	
	pitch = random_range(0.75, 1.15);
	
	audio_sound_pitch(type.sfx, pitch);
	
	scr_play_sfx(type.sfx);
	alarm[0] = shake_time;	
}