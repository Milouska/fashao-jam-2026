depth = -10;

if (instance_exists(target)) {
	var dir = point_direction(x,y,target.x,target.y);
	var dist = point_distance(x,y,target.x,target.y);
	
	if (dist > spd) and (!stuck) {
		x += lengthdir_x(spd, dir);
		y += lengthdir_y(spd, dir);
		image_index = 0;
		image_angle = dir - 43;
	} else {
		if (!stuck) {
			wiggle_amount = 15;
			stuck = true;
			with(target) {
				motion_add(dir, 0.5);
				deactivated = true;
			}
		}
		token_jump_y = target.token_jump_y;
		token_spin = target.spin * target.speed;
		wiggle_a += 0.3;
		wiggle_amount = approach(wiggle_amount, 0, 0.5);
		image_index = 1;
		x = target.x;
		y = target.y;
	}
} else {
	//fall away
	gravity = 0.5;
	image_angle += 1;
	image_index = 0;
	
	if (y > 500) instance_destroy();
}

image_xscale = lerp(image_xscale, 1, 0.2);
image_yscale = lerp(image_yscale, 1, 0.2);