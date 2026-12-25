var en = noone;
if (instance_exists(obj_enemy)) en = obj_enemy;
if (obj_control.is_endgame or (en != noone and en.type = EnemyType.THRONE)) {
	alpha = 1;
	if (en != noone and en.type = EnemyType.THRONE) {
		var e_hp = en.enemy_hp;
		e_hp = clamp(e_hp, 0, 10000);
		scale_to = 1 + ((en.max_enemy_hp - e_hp) / en.max_enemy_hp) * 4;
		alpha = 0.3 + 0.7 * ((en.max_enemy_hp - e_hp) / en.max_enemy_hp);
	}
	if (obj_control.is_endgame) {
		scale_to = 30;
		alpha = 1;
		white_alpha = lerp(white_alpha, 1, 0.2);
	}
	draw_sprite_ext(spr_bg, 0, room_width / 2, room_height / 2, scale, scale, 0, c_white, alpha);
	draw_sprite_ext(spr_bg_white, 0, room_width / 2, room_height / 2, scale, scale, 0, c_white, white_alpha);
} else {
	draw_set_alpha(alpha);
	//left half
	draw_sprite_part(spr_bg, 0, 0, 0, 160 + fork_x, 240, x - 160 - fork_x, y - 120);

	//right half
	draw_sprite_part(spr_bg, 0, 160 - fork_x, 0, 160 + fork_x, 240, x, y - 120);

	draw_set_alpha(1);
}