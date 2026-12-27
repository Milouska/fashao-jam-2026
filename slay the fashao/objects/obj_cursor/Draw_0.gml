//draw cursor
var cursor_dir = point_direction(room_width / 2, room_height / 2, mouse_x, mouse_y);
var cursor_dist = point_distance(room_width / 2, room_height / 2, mouse_x, mouse_y);
for (var i = sword_dig; i < sprite_get_number(spr_cursor) - 1; i ++) {
	draw_sprite_ext(spr_cursor, i, mouse_x + lengthdir_x(cursor_dist/64, cursor_dir) * (i - sword_dig), mouse_y + lengthdir_y(cursor_dist/64, cursor_dir) * (i - sword_dig), 1, 1, cursor_ang, c_white, 1);
}
