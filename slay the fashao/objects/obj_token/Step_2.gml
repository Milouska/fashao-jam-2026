if (type == TokenType.WISDOM) and (selected == false or (is_perk_active("twoRings") and value = 1)) and (obj_control.turn_finished == false) and (instance_exists(obj_line)){
	var dir = point_direction(x, y, mouse_x, mouse_y);
	wisdom_dir_total += angle_difference(wisdom_prev_dir, dir);
	wisdom_prev_dir = dir;
	
	if (abs(wisdom_dir_total) > 360) {
		var has_int = true;
		with(obj_control){
			if (game_state == GameState.COMBAT) {
				if (inteligence > 0) and (!other.deactivated){
					if (!array_contains(collided_tokens, other.id)) array_push(collided_tokens, other.id);
					inteligence = approach(inteligence, 0, 1);
					//create int effect
					var stat = instance_create_depth(32, 135, -4, obj_stat);
					stat.type = TokenType.INTELIGENCE;
					stat.target_x = other.x;
					stat.target_y = other.y;
				} else {
					has_int = false;
				}
			}
			// WHile walking, we skip the check
	        if (game_state != GameState.COMBAT) {
				array_push(collided_tokens, other.id);
	            end_player_turn()
	        }
		}
		with(obj_token) {
			if (type == TokenType.WISDOM) and (has_int) {
				wisdom_prev_dir = dir;
				wisdom_dir_total = 0;
			}
		}
		if (has_int) and (!deactivated) {
			play_token_hit();
			if (is_perk_active("twoRings")) {
				if (value = 1) and (selected = false) {
					selected = true;
					wisdom_prev_dir = dir;
					wisdom_dir_total = 0;
					show_activated_perk("twoRings", true)
					if (target = true) and is_perk_active("target") {
						with(obj_enemy) {
							take_damage(1)
						}
						target = false;
						target_scale = 2;
						show_activated_perk("target", true)
					}
				} else {
					value = 2;
				}
			} else {
				if (target = true) and is_perk_active("target") {
					with(obj_enemy) {
							take_damage(1)
						}
					target = false;
					target_scale = 2;
					show_activated_perk("target", true)
				}
				selected = true;
			}
		} else {
			obj_control.int_shake = 10;
			wisdom_prev_dir = dir;
			wisdom_dir_total = 0;
			token_jump_a = pi;
			audio_play_sound(sfx_wisdom_click, 1, false, 1, 0, random_range(0.8, 1.2));
		}
	}
} else {
	wisdom_dir_total = 0;
}
