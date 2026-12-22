image_alpha = approach(image_alpha, 0, 0.004);
if (y > _floor) {
	vspeed = -abs(vspeed) / 1.5;
	y += vspeed;
}

if (image_alpha = 0) instance_destroy();