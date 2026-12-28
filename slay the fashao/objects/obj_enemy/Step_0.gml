x = room_width / 2;
y = room_height / 2;

switch (enemy_state) {
	case EnemyState.APPEAR:
		enemy_alpha = approach(enemy_alpha, 1, 0.02 * 2);
		enemy_a = approach(enemy_a, pi, pi / 75 * 2);
		enemy_y = sin(enemy_a) * 64;
		enemy_scale = approach(enemy_scale, 1, 0.5 / 50 * 2);
		
		if (enemy_a = pi) {
			enemy_state = EnemyState.IDLE;
			enemy_scale = 1;
			enemy_alpha = 1;
            
            if (is_perk_active("longBow")) {
                enemy_shake = 32;
                enemy_hp -= 2
								show_activated_perk("longBow")
            }

			if (type = EnemyType.CLOUD_MONKEY) {
				var target_ang = random(360);
				var target_len = obj_barier.radius * 0.6;
				
				repeat(clouds) {
					var cang = random(360);
					var clen = random_range(0,32);
					
					instance_create_depth(x+lengthdir_x(target_len,target_ang)+lengthdir_x(clen,cang),y+lengthdir_y(target_len,target_ang)+lengthdir_y(clen,cang),-1000,obj_cloud);
				}
			}
			
			if (type = EnemyType.THORNS) {
				with(obj_barier) {
					thorned = true;
				}
			}
		}
	break;
	case EnemyState.IDLE:
		intention_alpha = approach(intention_alpha, 1, 0.05);
		enemy_a += 0.02;
		enemy_rot = sin(enemy_a) * 5;
	break;
	case EnemyState.ATTACK:
		if (enemy_attacks[turn_count] > 0) {
			enemy_attack_a = approach(enemy_attack_a, pi / 4 * 3, 0.15);
			enemy_y = sin(abs(enemy_attack_a) + pi/4) * 64;
			enemy_scale = 1.4 - 0.4 * abs(enemy_attack_a / (pi/4*3));
		
			//attack player
			if (enemy_attack_a > 0) and (attacked = false) {
				var damage = enemy_attacks[turn_count];
                
				if (is_perk_active("pray") && global.perk_state.pray.count == 4) {
						damage = 1
						show_activated_perk("pray")
				}
				
				with(obj_shield) {
					if (damage > 0) {
						image_index = 1;
						image_xscale = 2;
						image_yscale = 2;
						damage --;
                        audio_play_sound(sfx_shield, 1, false)
					}
				}
				
				if (damage > 0) {
					obj_control.take_damage(damage);
					
					if (is_perk_active("thorns")) {
						enemy_hp -= damage * 2;
						show_activated_perk("thorns", true);
					}
				}
				
				if (damage = 0) and (is_perk_active("perfection")) {
					global.perk_state.perfection.active = true;
					show_activated_perk("perfection", true);
				}
				
				damage = max(0, damage);
                
                obj_control.stats.damage_taken += damage
				with(obj_camera) hshake = 20;
				attacked = true;
				
				if (type = EnemyType.LEECH) and (damage > 0) {
					repeat(leech) {
						var stats = [];
						if (obj_control.strength > 0) array_push(stats, 0);
						if (obj_control.endurance > 0) array_push(stats, 1);
						if (obj_control.wisdom > 0) array_push(stats, 3);
						if (obj_control.stamina > 0) array_push(stats, 2);
						if (obj_control.inteligence > 0) array_push(stats, 4);
						
						stats = array_shuffle(stats);
						
						var choice = stats[0];
						if (choice != undefined) {
							switch(choice) {
								case 0:
									obj_control.strength --;
									var stat = instance_create_depth(32,55,-4,obj_stat);
									stat.type = TokenType.STRENGTH;
								break;
								case 1:
									obj_control.endurance --;
									var stat = instance_create_depth(32,75,-4,obj_stat);
									stat.type = TokenType.ENDUREANCE;
								break;
								case 2:
									obj_control.stamina --;
									var stat = instance_create_depth(32,95,-4,obj_stat);
									stat.type = TokenType.STAMINA;
								break;
								case 3:
									obj_control.wisdom --;
									var stat = instance_create_depth(32,115,-4,obj_stat);
									stat.type = TokenType.WISDOM;
								break;
								case 4:
									obj_control.inteligence --;
									var stat = instance_create_depth(32,135,-4,obj_stat);
									stat.type = TokenType.INTELIGENCE;
								break;
							}
						}
					}
				}
				
				if (type = EnemyType.SPLIT_SCREEN) {
					var slash = instance_create_depth(room_width / 2, room_height / 2, -1000, obj_screen_slash);
					slash.image_angle = random(360);
                    audio_play_sound(sfx_screen_split, 1, false)
					with(obj_camera) {
						hshake = 40;
						vshake = 40;
					}
					obj_control.impact_timer = 4;
				}
			}
		}
		
		if (enemy_attack_a = pi / 4 * 3) or (enemy_attacks[turn_count] = 0) {
			enemy_attack_a = - pi / 4 * 3;
			enemy_state = EnemyState.IDLE;
			enemy_scale = 1;
			attacked = false;
			
			if (is_perk_active("pray")) {
					global.perk_state.pray.count = (global.perk_state.pray.count + 1) % 5
			}	

			if (turn_count < array_length(enemy_attacks) - 1) {
				turn_count ++;
			} else {
				turn_count = 0;
			}
            
            // Attack ended. We have to make sure player's turn starts again
			if (enemy_hp > 0) {
	            call_later(0.4, time_source_units_seconds, method(self, function() {
	                obj_control.start_player_turn()
				
					with(obj_shield) {
						gone = true;
					}
	            }))
			}
		}
	break;
	case EnemyState.DEATH:
		enemy_alpha = approach(enemy_alpha, 0, 0.05);
		if (enemy_alpha = 0) and (obj_control.player_hp > 0) {
			instance_destroy();
			with(obj_shield) {
				gone = true;
			}
		}
	break;
}

if (enemy_hp <= 0) and (enemy_state != EnemyState.DEATH) {
	/* PREVENTED SPAWNING OUTSIDE OF COMBAT BUT SOMETIMES DELETED TOKENS THAT THE GAME STILL NEEDED IN end_player_turn
	with(obj_token) {
		instance_destroy();
	}
	*/
	enemy_state = EnemyState.DEATH;
	enemy_shake = 24;
}

if (enemy_shake > 0) {
	enemy_shake = approach(enemy_shake, 0, 2);
	var ang = random(360);
	shake_x = lengthdir_x(enemy_shake, ang);
	shake_y = lengthdir_y(enemy_shake, ang);
} else {
	shake_x = 0;
	shake_y = 0;
}

if (bubble_barrier) {
	bubble_alpha = approach(bubble_alpha, 1, 0.05);
	bubble_scale = lerp(bubble_scale, 1, 0.2);
	bubble_a += 0.1;
	bubble_xscale = 1 - sin(bubble_a) * 0.05 * ((bubble_shake + 4)/4);
	bubble_yscale = 1 - cos(bubble_a) * 0.05 * ((bubble_shake + 4)/4);
} else {
	bubble_scale = lerp(bubble_scale, 0, 0.2);
	bubble_alpha = approach(bubble_alpha, 1, 0.1);
}

bubble_shake = approach(bubble_shake, 0, 0.6);