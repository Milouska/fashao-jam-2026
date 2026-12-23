var en = noone;
if (instance_exists(obj_enemy)) en = obj_enemy;
if (obj_control.is_endgame or (en != noone and en.type = EnemyType.THRONE)) {
	alpha = 1;
	if (en != noone and en.type = EnemyType.THRONE) {
		scale_to = ((10 - en.enemy_hp) / 10) * 5;
		alpha = 0.3 + 0.7 * ((10 - en.enemy_hp) / 10);
	}
	if (obj_control.is_endgame) {
		scale_to = 30;
		alpha = 1;
	}
	draw_sprite_ext(spr_bg, 0, room_width / 2, room_height / 2, scale, scale, 0, c_white, alpha);
} else {
	draw_set_alpha(alpha);
	//left half
	draw_sprite_part(spr_bg, 0, 0, 0, 160 + fork_x, 240, x - 160 - fork_x, y - 120);

	//right half
	draw_sprite_part(spr_bg, 0, 160 - fork_x, 0, 160 + fork_x, 240, x, y - 120);

	draw_set_alpha(1);
}