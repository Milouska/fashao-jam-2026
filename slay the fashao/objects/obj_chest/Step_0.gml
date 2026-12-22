switch (state) {
	case 0:
		len_target = 80;
		image_alpha = lerp(image_alpha, 0.6, 0.2);
		image_xscale = lerp(image_xscale, 1 * scale, 0.2);
		image_yscale = lerp(image_yscale, 1 * scale, 0.2);
	break;
	case 1:
		len_target = 200;
		image_alpha = lerp(image_alpha, 0, 0.2);
		image_xscale = lerp(image_xscale, 2 * scale, 0.2);
		image_yscale = lerp(image_yscale, 2 * scale, 0.2);
		if (image_alpha < 0.01) instance_destroy();
	break;
}

x = room_width / 2 + lengthdir_x(len, dir);
y = room_height / 2 + lengthdir_y(len, dir);
len = lerp(len, len_target, 0.2);

depth = 50;

if (opened) {
	image_index = 1;
	if (droped = false) {
		droped = true;
		for (var i = 0; i < 3; i ++) {
			var perk = instance_create_depth(x, y - 24, 0, obj_perk);
			perk.target_x = x - 96 + i * 96;
			perk.target_y = y - 128;
		}
		
		repeat(150) {
			instance_create_depth(x, y-12, -1, obj_dust);
		}
	}
}