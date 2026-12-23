if (instance_exists(target)) {
	x = target.x;
	y = target.y;
	scale_wobble += wobble_spd * wobble_index;
	if (target.selected) wobble_index = 2;
	image_xscale = scale - abs(scale * sin(scale_wobble));
	if (scale_wobble > pi / 2 *3) instance_destroy();
	len_index = target.image_xscale;
} else {
	scale = approach(scale, 0, 0.05);
	image_xscale = scale;
	image_yscale = scale;
	if (scale = 0) instance_destroy();
}

ang += side * spd;