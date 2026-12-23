image_alpha = approach(image_alpha, 1, 0.06);

repeat(3) {
	var shiny = instance_create_depth(x, y, 1, obj_shiny);
	shiny.target = id;
}

x = lerp(x, target_x, 0.1);
y = lerp(y, target_y, 0.1);


var start_x = x - sprite_width / 2;
var start_y = y - sprite_height / 2;
var inside = point_in_rectangle(mouse_x, mouse_y, start_x, start_y, start_x + sprite_width, start_y + sprite_height);

if (inside && !is_hovered && is_undefined(global.hovered_perk)) {
    is_hovered = true;
    global.hovered_perk = get_perk_info(perk.id);
} else if (!inside && is_hovered) {
    is_hovered = false;
    global.hovered_perk = undefined;
}