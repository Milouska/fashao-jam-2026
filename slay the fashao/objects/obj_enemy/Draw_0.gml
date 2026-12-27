var damage_offset = 48;

if (obj_control.is_endgame) {
    shader_set(sh_grayscale)
}

if (enemy_state != EnemyState.APPEAR) {
	var damage = 0;
	if (turn_count < array_length(enemy_attacks)) {
		damage = enemy_attacks[turn_count]
	}
	
	if (type = EnemyType.LUTE) damage = array_length(bubble_melody);

	if (is_perk_active("pray") && global.perk_state.pray.count == 4) {
    damage = min(damage, 1)
		show_activated_perk("pray")
}
	
	if (damage > 0) {
		for (var i = 0; i < damage; i++) {
			if (type = EnemyType.LUTE) and (bubble_failed = false) {
				draw_sprite_ext(spr_notes_damage, bubble_melody[i] - 1, room_width / 2 - (damage / 2) * damage_offset + i * damage_offset + damage_offset / 2, room_height / 2 - 128, 0.2, 0.2, 0, c_white, intention_alpha);
				if (i = 0) {
					draw_sprite_ext(spr_notes_damage, bubble_melody[i] - 1 + 3, room_width / 2 - (damage / 2) * damage_offset + i * damage_offset + damage_offset / 2, room_height / 2 - 128, 0.2, 0.2, 0, c_white, intention_alpha);
				}
				if (i = damage - 1) {
					draw_sprite_ext(spr_notes_damage, bubble_melody[i] - 1 + 6, room_width / 2 - (damage / 2) * damage_offset + i * damage_offset + damage_offset / 2, room_height / 2 - 128, 0.2, 0.2, 0, c_white, intention_alpha);
				}
			} else {
				draw_sprite_ext(spr_damage, 1, room_width / 2 - (damage / 2) * damage_offset + i * damage_offset + damage_offset / 2, room_height / 2 - 128, 0.2, 0.2, 0, c_white, intention_alpha);
				if (i = 0) {
					draw_sprite_ext(spr_damage, 2, room_width / 2 - (damage / 2) * damage_offset + i * damage_offset + damage_offset / 2, room_height / 2 - 128, 0.2, 0.2, 0, c_white, intention_alpha);
				}
				if (i = damage - 1) {
					draw_sprite_ext(spr_damage, 3, room_width / 2 - (damage / 2) * damage_offset + i * damage_offset + damage_offset / 2, room_height / 2 - 128, 0.2, 0.2, 0, c_white, intention_alpha);
				}
			}
		}
		for (var i = 0; i < damage; i++) {
			if (type = EnemyType.LUTE) {
				if (bubble_failed = false) {
					for (var j = 0; j < array_length(bubble_melody); j ++) {
						draw_sprite_ext(spr_notes, bubble_melody[j] - 1, room_width / 2 - (damage / 2) * damage_offset + j * damage_offset + damage_offset / 2, room_height / 2 - 128, 0.2, 0.2, 0, c_white, intention_alpha);
					}
				} else {
					for (var j = 0; j < array_length(bubble_melody); j ++) {
						draw_sprite_ext(spr_notes, bubble_melody[j] - 1 + 3, room_width / 2 - (damage / 2) * damage_offset + j * damage_offset + damage_offset / 2, room_height / 2 - 128, 0.2, 0.2, 0, c_white, intention_alpha);
					}
				}
			} else {
				draw_sprite_ext(spr_damage, 0, room_width / 2 - (damage / 2) * damage_offset + i * damage_offset + damage_offset / 2, room_height / 2 - 128, 0.2, 0.2, -45, c_white, intention_alpha);
			}
		}
	}
	
	var max_hp_row = 6;
	var hp_deg_offset = 10;
	var hp_len_offset = 18;
	for (var i = 0; i < max_enemy_hp; i++) {
		var hp_dir = 210 + min(max_hp_row, max_enemy_hp) / 2 * hp_deg_offset - floor(i/max_hp_row) * max_hp_row * hp_deg_offset + hp_deg_offset / 2;
		var len = 96 + hp_len_offset * floor(i/max_hp_row);
		
		draw_sprite_ext(spr_enemy_hp, 1, x + lengthdir_x(len, hp_dir + i * hp_deg_offset), y + lengthdir_y(len, hp_dir + i * hp_deg_offset), 0.3, 0.3, 0, c_white, enemy_alpha * 0.75);
		
		if (i < enemy_hp) {
			draw_sprite_ext(spr_enemy_hp, 0, x + lengthdir_x(len, hp_dir + i * hp_deg_offset), y + lengthdir_y(len, hp_dir + i * hp_deg_offset), 0.3, 0.3, random(360), c_white, enemy_alpha * 0.75);
		}
	}
}

draw_sprite_ext(sprite_index, type, room_width / 2 + shake_x, room_height / 2 - enemy_y + shake_y, enemy_scale, enemy_scale, enemy_rot, c_white, enemy_alpha);

if (obj_control.is_endgame) {
    shader_reset()
    shader_set(sh_invert)
}

if (bubble_barrier) {
	draw_sprite_ext(spr_bubble, 0, room_width / 2 + shake_x, room_height / 2 - enemy_y + shake_y, bubble_scale * bubble_xscale * enemy_scale, bubble_scale * bubble_yscale * enemy_scale, bubble_ang + random_range(-bubble_shake * 4, bubble_shake * 4), c_white, bubble_alpha);
}

if (obj_control.is_endgame) {
    shader_reset()
}