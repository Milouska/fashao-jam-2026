depth = -9999;
if (!surface_exists(surf)) surf = surface_create(room_width, room_height);
surface_set_target(surf);
draw_clear_alpha(c_white, 0);
var index = obj_control.is_endgame;
with(obj_line) {
	if (draw_id = other.draw_id) {
		draw_sprite_ext(spr_line, index, x, y, image_xscale, image_yscale, image_angle, c_white, 1);
		draw_sprite_ext(spr_line_end, index, x, y, image_yscale, image_yscale, image_angle, c_white, 1);
		draw_sprite_ext(spr_line_end, index, x + lengthdir_x(image_xscale, image_angle), y + lengthdir_y(image_xscale, image_angle), image_yscale, image_yscale, image_angle, c_white, 1);
	}
}
surface_reset_target();

var del = true;
with(obj_line) {
	if (draw_id = other.draw_id) {
		del = false;
		can_delete = true;
	}
}
if (del) and (can_delete) instance_destroy();