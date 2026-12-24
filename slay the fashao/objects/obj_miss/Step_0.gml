vspeed = lerp(vspeed, -0.5, 0.1);
image_xscale = lerp(image_xscale, 0.35, 0.2);
image_yscale = lerp(image_yscale, 0.35, 0.2);

if (image_xscale > 0.3) {
	life = approach(life, 0, 1);
	if (life = 0) {
		image_alpha = approach(image_alpha, 0, 0.03);
		if (image_alpha = 0) instance_destroy();
	}
}

image_index = obj_control.is_endgame;

depth = -100;