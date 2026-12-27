//draw cursor
/*
var cursor_dir = point_direction(room_width / 2, room_height / 2, mouse_x, mouse_y);
var cursor_dist = point_distance(room_width / 2, room_height / 2, mouse_x, mouse_y);
for (var i = sword_dig; i < sprite_get_number(spr_cursor) - 1; i ++) {
	draw_sprite_ext(spr_cursor, i, mouse_x + lengthdir_x(cursor_dist/64, cursor_dir) * (i - sword_dig), mouse_y + lengthdir_y(cursor_dist/64, cursor_dir) * (i - sword_dig), 1, 1, cursor_ang, c_white, 1);
}
*/
var cursor_rot_to = (mouse_x - mouse_xprevious) / 5;
cursor_rot += angle_difference(cursor_rot_to, cursor_rot) * 0.2;
c_col = c_white;
if (obj_control.is_endgame) c_col = c_black;
draw_sprite_ext(spr_hand_cursor, image_index, mouse_x, mouse_y, 1, 1, cursor_rot, c_col, 1);