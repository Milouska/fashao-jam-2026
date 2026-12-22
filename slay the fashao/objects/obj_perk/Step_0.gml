image_alpha = approach(image_alpha, 1, 0.06);
/*
repeat(3) {
	var ang = random(360);
	var len = random_range(6,24);
	instance_create_depth(x + lengthdir_x(len, ang), y + lengthdir_y(len, ang), 1, obj_dust);
}
*/
x = lerp(x, target_x, 0.1);
y = lerp(y, target_y, 0.1);