image_alpha = approach(image_alpha, 1, 0.06);

repeat(3) {
	var shiny = instance_create_depth(x, y, 1, obj_shiny);
	shiny.target = id;
}

x = lerp(x, target_x, 0.1);
y = lerp(y, target_y, 0.1);