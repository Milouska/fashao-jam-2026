//drawing

if (mouse_check_button_pressed(mb_left) && !turn_finished) {
	draw_id = irandom(1000);
	draw_surf = instance_create_depth(0, 0, -999, obj_line_surface);
	draw_surf.draw_id = draw_id;
	
    swipe_started = true;
	
	var line = instance_create_depth(mouse_x, mouse_y, -1, obj_line);
	line.image_angle = point_direction(mouse_x, mouse_y, mouse_xprevious, mouse_yprevious);
	line.image_xscale = 1;
	line.image_yscale = 2;
	line.draw_id = draw_id;
	
	audio_play_sound(sfx_draw_start, 1, false, 1, 0.2, 0.8);
    
    //audio_play_sound(sfx_draw_start, 1, false)
    call_later(3, time_source_units_frames, function() {
        if(obj_control.swipe_started) {
            audio_play_sound(sfx_draw_sustain, 1, true)
        }
    })
    
    with(obj_token) {
        if (type = TokenType.WISDOM) {
            wisdom_dir_total = 0;
            wisdom_prev_dir = point_direction(x, y, mouse_x, mouse_y);
        }
    }
    
    stamina_cd = stamina * stamina_inc + 5;
	
	if (is_perk_active("perfection") and global.perk_state.perfection.active = true) {
		stamina_cd += 2 * stamina_inc;
		global.perk_state.perfection.active = false;
	}
	
	if (is_perk_active("electrolytes")) {
		stamina_cd *= 1.15;
	}
	
	if (is_perk_active("baterry")) {
		stamina_cd += global.perk_state.baterry.conserved_stamina;
	}
	
	stamina_cd_max = stamina_cd;
}

if (mouse_check_button(mb_left) && swipe_started && !turn_finished) {
	
    var dist = point_distance(mouse_x, mouse_y, mouse_xprevious, mouse_yprevious);
	
	var volume = dist / 32;
	volume = clamp(volume, 0, 1);
	var pitch = dist / 48;
	pitch = clamp(pitch, 0.3, 2);
	
	audio_sound_gain(sfx_draw_sustain, volume, 1);
	audio_sound_pitch(sfx_draw_sustain, pitch);
	
	//If we run out of concentration, we stop the movement
	if (game_state == GameState.COMBAT && !time_stopped) {
		stamina_cd = approach(stamina_cd, 0, 1);
		if (is_perk_active("lamp") and warm and (stamina_cd > 0)) stamina_cd += 0.75;
		stamina_y = lerp(stamina_y, 0, 0.2);
	}
	
	if (stamina_cd == 0) and (game_state = GameState.COMBAT) {
		end_player_turn();
		return
	}
	
	//Warmth from lamp check
	var warmed = false;
	if (is_perk_active("lamp")) {
		var lamp_token = noone;
		with(obj_token) {
			if (type = TokenType.LAMP_PERK) {
				lamp_token = id;
			}
		}
		if (lamp_token != noone) {
			if (point_distance(mouse_x, mouse_y, lamp_token.x, lamp_token.y) < lamp_token.light_radius) {
				warmed = true;
			} else {
				warmed = false;
			}
		}
	}
	warm = warmed;
	
	//Check if player didnt go through thorns when fighting that enemy
	if (instance_exists(obj_enemy) and obj_enemy.type = EnemyType.THORNS) and (instance_exists(obj_barier) and point_distance(room_width/2,room_height/2,mouse_x, mouse_y) > obj_barier.radius) {
		if (thorned = false) {
			take_damage(1);
			thorned = true;
			with(obj_camera) {
				hshake = 10;
				vshake = 10;
			}
		}
	}
	
	//Reset thorned
	if (instance_exists(obj_barier) and point_distance(room_width/2,room_height/2,mouse_x, mouse_y) < obj_barier.radius) {
		thorned = false;
	}
	
	//screen break line collision check
	if (instance_exists(obj_screen_slash) && game_state != GameState.OVER) {
		var screen = collision_line(mouse_x, mouse_y, mouse_xprevious, mouse_yprevious, obj_screen_slash, true, true);
		if (screen) {
			end_player_turn()
			with(obj_camera) {
				hshake = 20;
				vshake = 20;
			}
			with(screen) shake = 20;
			return
		}
	}
    
    if (dist < 3) return
    
	var line = instance_create_depth(mouse_x, mouse_y, -1, obj_line);
	line.image_angle = point_direction(mouse_x, mouse_y, mouse_xprevious, mouse_yprevious);
	line.image_xscale = dist
	line.image_yscale = 2;
	line.draw_id = draw_id;
	if (warm) line.col = make_colour_rgb(223, 156, 111);
	
	//spawn draw line vfx
	var limit = 120;
	var vfx_step = 4;
	var xx = mouse_xprevious;
	var yy = mouse_yprevious;
	var vfx_dist = point_distance(xx, yy, mouse_x, mouse_y);
	var vfx_dir = point_direction(xx, yy, mouse_x, mouse_y);
	while (vfx_dist > vfx_step+1 and limit > 0) {
		repeat(2) {
			var vfx = instance_create_depth(xx, yy, -9999, obj_line_vfx);
			if (warm) vfx.col = make_colour_rgb(223, 156, 111);
		}
		xx += lengthdir_x(vfx_step, vfx_dir);
		yy += lengthdir_y(vfx_step, vfx_dir);
		vfx_dist = point_distance(xx, yy, mouse_x, mouse_y);
		limit --;
	}
	repeat(10) {
		var vfx = instance_create_depth(xx, yy, -9999, obj_line_vfx);
		if (warm) vfx.col = make_colour_rgb(223, 156, 111);
	}

    var collidee = collision_line(mouse_x, mouse_y, mouse_xprevious, mouse_yprevious, obj_token, true, true)
    
    // We ignore wisdom tokens, as those have special detection
    if (collidee && !array_contains(collided_tokens, collidee.id) && collidee.type != TokenType.WISDOM) and (collidee.deactivated = false) {
		if (collidee.type = TokenType.NIGHTMARE_TOKEN) {
			take_damage(1);
			audio_play_sound(sfx_enemy_attack_end, 10, false, 0, 0, random_range(0.8, 1.2));
			with(obj_camera) {
				hshake = 10;
				vshake = 10;
			}
			var token_flash = instance_create_depth(collidee.x,collidee.y,-100,obj_token_quickflash);
			token_flash.image_index = collidee.type;
			token_flash.image_speed = 0;
			token_flash.sprite_index = collidee.sprite_index;
			token_flash.image_angle = collidee.image_angle;
			with(collidee) instance_destroy();
			
			return;
		}
		
		if (collidee.type = TokenType.BUBBLE_TOKEN) {
			audio_play_sound(sfx_bubble_pop, 4, false, 1, 0, random_range(0.8, 1.2));
			
			var token_flash = instance_create_depth(collidee.x,collidee.y,-100,obj_token_quickflash);
			token_flash.image_index = 7;
			token_flash.image_speed = 0;
			token_flash.sprite_index = collidee.sprite_index;
			token_flash.image_angle = collidee.image_angle;
			with(collidee) instance_destroy();
			
			return;
		}

		if (collidee.type == TokenType.TIME_STOP_PERK) {
			show_activated_perk("odurawaz")
			time_stopped = true
			time_stopped_used = true
			with(collidee) instance_destroy();
			return
		}
		
		if (collidee.type = TokenType.NOTE1_TOKEN or collidee.type = TokenType.NOTE2_TOKEN or collidee.type = TokenType.NOTE3_TOKEN) {
			if (instance_exists(obj_enemy)) {
				var number_notes = 0;
				with(obj_token) {
					if (type = TokenType.NOTE1_TOKEN or type = TokenType.NOTE2_TOKEN or type = TokenType.NOTE3_TOKEN) number_notes ++;
				}
                
                // By default pitch is correct. 
                // If it is played wrong (line 137) it will choose a random pitch off-key
                var note_pitch = 1
				
				if (obj_enemy.bubble_failed = false) and (collidee.note = obj_enemy.bubble_melody[obj_enemy.enemy_attacks[obj_enemy.turn_count] - number_notes]) {
                    if (number_notes = 1) {
						with(obj_enemy) {
							bubble_barrier = false;
							bubble_scale = 2;
							bubble_shake = 10;
							enemy_shake = 10;
						}
					}
				} else {
					obj_enemy.bubble_failed = true;
          note_pitch = choose(0.35, 0.45, 1.33, 1.7)
				}
                    
                // Play note
                switch(collidee.type) {
                    case TokenType.NOTE1_TOKEN:
                        audio_play_sound(sfx_enemy_lute_2, 1, false, 1, 0, note_pitch)
                        break;
                    
                    case TokenType.NOTE2_TOKEN:
                        audio_play_sound(sfx_enemy_lute_1, 1, false, 1, 0, note_pitch)
                        break;  
                    
                    case TokenType.NOTE3_TOKEN:
                        audio_play_sound(sfx_enemy_lute_3, 1, false, 1, 0, note_pitch)
                        break;    
                }
                
                
				with(collidee) instance_destroy();
			}
			
			return;
		}
		
        array_push(collided_tokens, collidee.id)
        collidee.selected = true
        collidee.play_token_hit()

				// Spawn combo markers
				// var len = array_length(collided_tokens)
				// if (len > 5) {
				// 	var inst = instance_create_depth(collidee.x, collidee.y, -500, obj_combo_indicator)
				// 	inst.text = len
				// 	inst.color = struct_get(obj_control, string("{0}_col", get_token_name(collidee.type)))
				// }
		
		if (collidee.target = true) and is_perk_active("target") {
			with(obj_enemy) {
				take_damage(1, 0)
			}
			collidee.target = false;
			collidee.target_scale = 2;
			show_activated_perk("target", true)
		}
        
        // WHile walking, we skip the check
        if (game_state != GameState.COMBAT) {
            end_player_turn()
            return
        }
        
        // If we were using strength OR endurance and the other is hit, we stop the movement
        for (var i = 0; i < array_length(collided_tokens); i++) {
            var element = collided_tokens[i]
            
            if (element.type == TokenType.STRENGTH || element.type == TokenType.ENDUREANCE) {
                if (collided_first_type > -1 && collided_first_type != element.type) {
					if (is_perk_active("baterry")) {
						global.perk_state.baterry.conserved_stamina = stamina_cd;
					}
                    end_player_turn()
                } else {
                    collided_first_type = element.type
                }
            }
        }
    }
} else {
	stamina_y = lerp(stamina_y, -12, 0.2);
}

if (mouse_check_button_released(mb_left)) {
    if (!turn_finished) {
        if (swipe_started && game_state == GameState.COMBAT) {
			if (is_perk_active("baterry")) {
				global.perk_state.baterry.conserved_stamina = stamina_cd;
			}
            end_player_turn()
        } else {
            // In other states, we allow free drawing
            with(obj_line) disappear = true;
    		with(obj_token) wisdom_dir_total = 0;
        }
    }
    
    swipe_started = false;
	
	var dist = point_distance(mouse_x, mouse_y, mouse_xprevious, mouse_yprevious);
    play_draw_end(dist);
}

mouse_xprevious = mouse_x;
mouse_yprevious = mouse_y;