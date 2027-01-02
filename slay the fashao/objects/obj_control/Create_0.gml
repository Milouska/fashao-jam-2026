depth = -1
randomize()

defaults = {
    HP: 6, 
    STRENGHT: 1,
    ENDURANCE: 1, 
    STAMINA: 5,
    WISDOM: 0, 
    INTELLIGENCE: 4, 
}

stats = {
    enemies_killed: 0,
    damage_taken: 0,
    damage_given: 0,
    tokens_sliced: 0,
    tokens_max_combo: 0,
    damage_final_boss: 0,
    enemies_killed_heaven: 0,
}

// After players beat final boss, we unlock the choice at the beginning of the game
ini_open("data.ini")
has_beat_final_boss = ini_read_real("stats", "has_beat_final_boss", 0)
ini_close()

swipe_started = false;
is_endgame = false;

// Global shader setup
application_surface_draw_enable(false);

u_tint   = shader_get_uniform(sh_post, "u_tint");
u_amount = shader_get_uniform(sh_post, "u_amount");
u_impact = shader_get_uniform(sh_post, "u_impact");
u_time   = shader_get_uniform(sh_post, "u_time");
u_res    = shader_get_uniform(sh_post, "u_resolution");

//////////////////////////////////////////
/// Audio
//////////////////////////////////////////

audio_play_sound(sfx_main_theme, 8, true, 0.3)
//synced audio for enemies
sfx_cloudmonkey = audio_play_sound(sfx_enemy_cloudmonkey, 6, true, 0)
sfx_firelord = audio_play_sound(sfx_enemy_firelord, 6, true, 0)
sfx_giant = audio_play_sound(sfx_enemy_giant, 6, true, 0)
sfx_splitscreen = audio_play_sound(sfx_enemy_split_screen, 6, true, 0)
sfx_thorns = audio_play_sound(sfx_enemy_thorns, 6, true, 0)
sfx_fihh = audio_play_sound(sfx_enemy_fihh, 6, true, 0)
sfx_heaven = audio_play_sound(sfx_enemy_heaven, 1, true, 0)

function increase_heaven_volume(new_volume) {
    audio_sound_gain(sfx_heaven, new_volume, 60)
}

token_select_pitch = 0.9;

function play_draw_end(pitch = 8) {
    if (audio_is_playing(sfx_draw_sustain)){
		if (audio_is_playing(sfx_draw_end)) audio_stop_sound(sfx_draw_end);
        var draw_end = audio_play_sound(sfx_draw_end, 1, false);
		if (audio_is_playing(draw_end)) audio_sound_gain(draw_end, 0.3, 0);
		if (audio_is_playing(draw_end)) audio_sound_pitch(draw_end, 0.8);
    }
    audio_stop_sound(sfx_draw_sustain)
}

//////////////////////////////////////////
/// Tokens
//////////////////////////////////////////
strength = defaults.STRENGHT;
strength_col = make_colour_rgb(209, 15, 76);
endurance = defaults.ENDURANCE;
endurance_col = make_colour_rgb(100, 164, 164);
stamina = defaults.STAMINA;
stamina_col = make_colour_rgb(99, 179, 29);
wisdom = defaults.WISDOM;
wisdom_col = make_colour_rgb(254, 72, 222);
inteligence = defaults.INTELLIGENCE;
inteligence_col = make_colour_rgb(68, 48, 186);

player_hp = defaults.HP;
player_max_hp = defaults.HP
player_turn = 0

token_fatigue = 24;

stamina_cd = 0;
stamina_cd_max = 0;
stamina_inc = 9;
stamina_y = 0;
warm = false;

time_stopped = false
time_stopped_used = false

//draw surface
draw_surf = noone;
draw_id = irandom(1000);

int_shake = 0;

thorned = false; //for checking thorn interaction

function heal(by = 1) {
    player_hp = min(player_hp + by, player_max_hp)    
}

game_state = GameState.WALK
game_rounds = 0

enemy = noone


////////////// DO NOT REORDER THESE vvvvvv
enum TokenType {
    // THESE ICONS HAVE DIFFERENT SHAPES
    STRENGTH,
    ENDUREANCE,
    STAMINA,
    WISDOM,
	INTELIGENCE,
    
    // THESE ICONS ARE ROUND, WITH SOME ART IN IT
    EVENT_FOUNTAIN,
    EVENT_BALANCE,
    EVENT_FORK,
	EVENT_KEY,
    EVENT_WALK,
    EVENT_HEAL,
    EVENT_COMBAT,
	
	// ENEMY TOKENS
	NIGHTMARE_TOKEN,
	BUBBLE_TOKEN,
	NOTE1_TOKEN,
	NOTE2_TOKEN,
	NOTE3_TOKEN,
    
    BASIC_QUIT,
    BASIC_RESTART,
    BASIC_SCREENSHOT,
    
    EVENT_PERK,
    LAMP_PERK,
	EVENT_SKIP,
	EVENT_FULL_HEAL,
	TIME_STOP_PERK,
}
////////////// DO NOT REORDER THESE ^^^^^^

// Handle player turn & token collisions
collided_first_type = -1
collided_tokens = []
turn_finished = false

token_pool = [
    TokenType.STRENGTH,
    TokenType.ENDUREANCE,
    TokenType.STAMINA,
    TokenType.WISDOM,
    TokenType.INTELIGENCE
]

// Should be called when player can start turn
function start_player_turn() {
	collided_tokens = []
    turn_endurance = 0
    turn_finished = false

    if (is_perk_active("poisonFlask") && player_turn > 0 && instance_exists(obj_enemy)) {
        obj_enemy.take_damage(player_turn)
        show_activated_perk("poisonFlask", true)
    }
	
	var enemy_dead = false;
	with(obj_enemy) {
		if (enemy_hp <= 0) enemy_dead = true;
	}
	if (enemy_dead) return;

    player_turn += 1
        
    if (is_perk_active("crazyToad")) {
        obj_control.strength = 0
        obj_control.endurance = 0
        obj_control.stamina = 0
        obj_control.wisdom = 0
        obj_control.inteligence = 0

        repeat(irandom_range(1, min(game_rounds, 100))) {
            var token_key = array_choose(token_pool)
            var token_name = get_token_name(token_key)

            var current = struct_get(obj_control, token_name)
            struct_set(obj_control, token_name, current + 1)

            var stat = instance_create_depth(32, 55 + 20 * array_get_index(token_pool, token_key), -4, obj_stat);
			stat.type = token_key;
        }

        show_activated_perk("crazyToad", true)
    }
    
    if (is_perk_active("adaptation") && obj_enemy.enemy_attacks[obj_enemy.turn_count] > 0) or (!is_perk_active("adaptation")) {
        repeat(endurance) { spawn_token(TokenType.ENDUREANCE) }
    } else {
		if (is_perk_active("adaptation")) {
            show_activated_perk("adaptation", true)
        }
	}
    repeat(strength) { spawn_token(TokenType.STRENGTH) }
    repeat(wisdom) { spawn_token(TokenType.WISDOM) }
	
	if (is_perk_active("target")) {
		call_later(10, time_source_units_frames, method(self, function() {
			var nearest = instance_nearest(room_width / 2 + random_range(-10,10), room_height / 2 + random_range(-10,10), obj_token)
			with(nearest) target = true;
		}));
	}
	
	if (is_perk_active("pandorasBox")) and (global.perk_state.pandorasBox.first_combat = true) and (game_state = GameState.COMBAT) {
		global.perk_state.pandorasBox.first_combat = false;
		repeat(3) spawn_token(choose(TokenType.STRENGTH, TokenType.ENDUREANCE, TokenType.WISDOM))
        show_activated_perk("pandorasBox", true)
	}
	
	if (is_perk_active("lamp")) {
		spawn_token(TokenType.LAMP_PERK);
        show_activated_perk("lamp", true)
	}

    if (is_perk_active("odurawaz") && !time_stopped_used) {
        spawn_token(TokenType.TIME_STOP_PERK)
    }
	
	with(obj_enemy) {
		if (type == EnemyType.NIGHTMARE) {
			repeat(tokens_spawn) {
				obj_control.spawn_token(TokenType.NIGHTMARE_TOKEN);
			}
		}
		if (type == EnemyType.FISH) {
			if (obj_control.player_hp > 0) audio_play_sound(sfx_bubble_damage, 4, false, 1, 0, random_range(0.8, 1.2));
			repeat(bubbles_spawn) {
				obj_control.spawn_token(TokenType.BUBBLE_TOKEN);
			}
		}
		if (type == EnemyType.TRIDENT) {
			//if (obj_control.player_hp > 0) audio_play_sound(sfx_bubble_damage, 4, false, 1, 0, random_range(0.8, 1.2));
			var delay = 0.2;
			repeat(tridents_spawn) {
				call_later(delay, time_source_units_seconds, method(self, function() {
					audio_play_sound(sfx_enemy_trident, 4, false, 1, 0, random_range(0.8, 1.2));
			        var spear = instance_create_depth(room_width / 2, room_height / 2 - 128, -5, obj_trident);
					spear.target = instance_nearest(random_range(room_width/2-1000, room_height/2+1000), random_range(room_width/2-1000, room_height/2+1000), obj_token);
					
					with(obj_camera) {
						vshake = 16;
					}
					
					enemy_shake = 8;
			    }))
				delay += 0.2;
			}
		}
		if (type == EnemyType.LUTE) {
		    bubble_melody = [1, 2, 3];
		    bubble_melody = array_shuffle(bubble_melody);
			repeat(3 - enemy_attacks[turn_count]) {
				array_delete(bubble_melody, 0, 1);
			}
			
		    var delay = 0.25;
			var len = array_length(bubble_melody);
			
			switch(len) {
				case 3:
				    call_later(0 * delay, time_source_units_seconds, method(self, function() {
				        var token = instance_create_depth(room_width / 2, room_height / 2, 0, obj_token);
				        token.type = TokenType.NOTE1_TOKEN + (bubble_melody[0] - 1);
				        token.note = bubble_melody[0];
				        token.speed = random_range(2, 4);
				        token.direction = random(360);
						switch (bubble_melody[0]) {
							case 1:
								audio_play_sound(sfx_enemy_lute_2, 4, false, 1, 0, 1);
							break;
							case 2:
								audio_play_sound(sfx_enemy_lute_1, 4, false, 1, 0, 1);
							break;
							case 3:
								audio_play_sound(sfx_enemy_lute_3, 4, false, 1, 0, 1);
							break;
						}
				        enemy_shake = 8;
				    }));

				    call_later(1 * delay, time_source_units_seconds, method(self, function() {
				        var token = instance_create_depth(room_width / 2, room_height / 2, 0, obj_token);
				        token.type = TokenType.NOTE1_TOKEN + (bubble_melody[1] - 1);
				        token.note = bubble_melody[1];
				        token.speed = random_range(2, 4);
				        token.direction = random(360);
						switch (bubble_melody[1]) {
							case 1:
								audio_play_sound(sfx_enemy_lute_2, 4, false, 1, 0, 1);
							break;
							case 2:
								audio_play_sound(sfx_enemy_lute_1, 4, false, 1, 0, 1);
							break;
							case 3:
								audio_play_sound(sfx_enemy_lute_3, 4, false, 1, 0, 1);
							break;
						}
				        enemy_shake = 8;
				    }));

				    call_later(2 * delay, time_source_units_seconds, method(self, function() {
				        var token = instance_create_depth(room_width / 2, room_height / 2, 0, obj_token);
				        token.type = TokenType.NOTE1_TOKEN + (bubble_melody[2] - 1);
				        token.note = bubble_melody[2];
				        token.speed = random_range(2, 4);
				        token.direction = random(360);
						switch (bubble_melody[2]) {
							case 1:
								audio_play_sound(sfx_enemy_lute_2, 4, false, 1, 0, 1);
							break;
							case 2:
								audio_play_sound(sfx_enemy_lute_1, 4, false, 1, 0, 1);
							break;
							case 3:
								audio_play_sound(sfx_enemy_lute_3, 4, false, 1, 0, 1);
							break;
						}
				        enemy_shake = 8;
						bubble_barrier = true;
						bubble_failed = false;
				    }));
					break;
				case 2:
					call_later(0 * delay, time_source_units_seconds, method(self, function() {
				        var token = instance_create_depth(room_width / 2, room_height / 2, 0, obj_token);
				        token.type = TokenType.NOTE1_TOKEN + (bubble_melody[0] - 1);
				        token.note = bubble_melody[0];
				        token.speed = random_range(2, 4);
				        token.direction = random(360);
						switch (bubble_melody[0]) {
							case 1:
								audio_play_sound(sfx_enemy_lute_2, 4, false, 1, 0, 1);
							break;
							case 2:
								audio_play_sound(sfx_enemy_lute_1, 4, false, 1, 0, 1);
							break;
							case 3:
								audio_play_sound(sfx_enemy_lute_3, 4, false, 1, 0, 1);
							break;
						}
				        enemy_shake = 8;
				    }));

				    call_later(1 * delay, time_source_units_seconds, method(self, function() {
				        var token = instance_create_depth(room_width / 2, room_height / 2, 0, obj_token);
				        token.type = TokenType.NOTE1_TOKEN + (bubble_melody[1] - 1);
				        token.note = bubble_melody[1];
				        token.speed = random_range(2, 4);
				        token.direction = random(360);
						switch (bubble_melody[1]) {
							case 1:
								audio_play_sound(sfx_enemy_lute_2, 4, false, 1, 0, 1);
							break;
							case 2:
								audio_play_sound(sfx_enemy_lute_1, 4, false, 1, 0, 1);
							break;
							case 3:
								audio_play_sound(sfx_enemy_lute_3, 4, false, 1, 0, 1);
							break;
						}
				        enemy_shake = 8;
						bubble_barrier = true;
						bubble_failed = false;
				    }));
				    break;
				case 1:
					call_later(0 * delay, time_source_units_seconds, method(self, function() {
				        var token = instance_create_depth(room_width / 2, room_height / 2, 0, obj_token);
				        token.type = TokenType.NOTE1_TOKEN + (bubble_melody[0] - 1);
				        token.note = bubble_melody[0];
				        token.speed = random_range(2, 4);
				        token.direction = random(360);
						switch (bubble_melody[0]) {
							case 1:
								audio_play_sound(sfx_enemy_lute_2, 4, false, 1, 0, 1);
							break;
							case 2:
								audio_play_sound(sfx_enemy_lute_1, 4, false, 1, 0, 1);
							break;
							case 3:
								audio_play_sound(sfx_enemy_lute_3, 4, false, 1, 0, 1);
							break;
						}
				        enemy_shake = 8;
						bubble_barrier = true;
						bubble_failed = false;
				    }));
				    break;
				
				default:
				    break;
			}
		}
	}
}

function end_player_turn() {
    with(obj_line) disappear = true;
	with(tunnel_background) fork = false;
	with(obj_event_bg) {
		if (image_index = 2) {
			state = 1;
		}
	}
	with(obj_levelup_bg) state = 1;
        
    play_draw_end()

    time_stopped = false
        
    token_select_pitch = 0.9
    turn_finished = true
    swipe_started = false
    collided_first_type = -1

    var turn_strength = 0
    var turn_fireball = 0
    var turn_endurance = 0
    var turn_stamina = 0
    var turn_intelligence = 0
    
    var token_event_type = -1
    
    for (var i = 0; i < array_length(collided_tokens); i++) {
        var token = collided_tokens[i]
        switch(token.type) {
            case TokenType.ENDUREANCE:
                turn_endurance += token.value
                break
            case TokenType.STRENGTH:
                turn_strength += token.value
                break
            case TokenType.WISDOM:
                turn_fireball += token.value
                break
            case TokenType.STAMINA:
                turn_stamina += token.value
                break
            case TokenType.INTELIGENCE:
                turn_intelligence += token.value
                break
            case TokenType.BASIC_QUIT:
                call_later(20, time_source_units_frames, method({ token_event_type, inst: id }, function() {
                    game_end()
                }))
                break
            case TokenType.BASIC_RESTART:
                call_later(20, time_source_units_frames, method({ token_event_type, inst: id }, function() {
                    game_restart()
                }))
                break
            case TokenType.BASIC_SCREENSHOT:
                screenshot_prompt()
                with(obj_token) {
                    if (type == TokenType.BASIC_SCREENSHOT) {
                        instance_destroy()
                    }
                }
                return;
            // For heal event. We consume the token, heal player and get a random upcoming event
            case TokenType.EVENT_HEAL:
                player_max_hp += 1
                heal(3)
                token_event_type = get_random_weighted_event()
                break
            // Same with full heal
            case TokenType.EVENT_FULL_HEAL:
                heal(player_max_hp)
                token_event_type = get_random_weighted_event()
                break
			//Open chest in chest event
			case TokenType.EVENT_KEY:
				with(obj_chest) {
                    opened = true;
                    call_later(20, time_source_units_frames, function() {
                        audio_play_sound(sfx_chest, 1, false)
                    })
                }
				with(obj_token) instance_destroy();
				spawn_token(TokenType.EVENT_SKIP, 270, 24, 2, 270);
				turn_finished = false
				swipe_started = false
				collided_tokens = []
                
                // Cancel end of turn function early here
				return;
			case TokenType.EVENT_SKIP:
				with(obj_perk) {
					if (selected = false) instance_destroy();
				}
				with(obj_chest) state = 1;
				with(obj_token) instance_destroy();
				collided_tokens = []
		
			    call_later(20, time_source_units_frames, method(self, function() {
		            start_random_event()
		        }))
				return;
            
            // All non-value tokens aka EVENT tokens can just be saved
            default:
                token_event_type = get_token_event(token.type)
                
        }
    }
    
    with(obj_token) {
		if (type = TokenType.BUBBLE_TOKEN) {
			other.take_damage(1);
			if (obj_control.player_hp >= 0) audio_play_sound(sfx_bubble_damage, 4, false, 1, 0, random_range(0.6, 0.8));
			var token_flash = instance_create_depth(x,y,-100,obj_token_quickflash);
			token_flash.image_index = 7;
			token_flash.image_speed = 0;
			token_flash.sprite_index = sprite_index;
			token_flash.image_angle = image_angle;
			with(obj_camera) {
				hshake = 10;
				vshake = 10;
			}
		}
		instance_destroy();
	}
    
    // Collect combo before clearing
    var combo = array_length(collided_tokens)
    if (combo > stats.tokens_max_combo) {
        stats.tokens_max_combo = combo
    }
    
    collided_tokens = []
        
    // For events, we do not want to run code related to combat etc, 
    // so after the switch we do our logic and cancel the rest of the method
    if (token_event_type > -1) {
        call_later(20, time_source_units_frames, method({ token_event_type, inst: id }, function() {
            inst.start_event(token_event_type)
        }))
        
        return
    }

    // Up until here, we can treat WALK the same as COMBAT, however
    // there are no enemies. We simply change the global values here
    if (game_state == GameState.WALK) {
        strength += turn_strength
        wisdom += turn_fireball
        endurance += turn_endurance
        stamina += turn_stamina
        inteligence += turn_intelligence
		
		if (turn_strength) {
			var stat = instance_create_depth(32, 55, -4, obj_stat);
			stat.type = TokenType.STRENGTH;
		}
		if (turn_endurance) {
			var stat = instance_create_depth(32, 75, -4, obj_stat);
			stat.type = TokenType.ENDUREANCE;
		}
		if (turn_stamina) {
			var stat = instance_create_depth(32, 95, -4, obj_stat);
			stat.type = TokenType.STAMINA;
		}
		if (turn_fireball) {
			var stat = instance_create_depth(32, 115, -4, obj_stat);
			stat.type = TokenType.WISDOM;
		}
		if (turn_intelligence) {
			if (is_perk_active("bigBrain")) {
	            inteligence += 1
	            show_activated_perk("bigBrain")
	        }
			var stat = instance_create_depth(32, 135, -4, obj_stat);
			stat.type = TokenType.INTELIGENCE;
		}
        
        call_later(20, time_source_units_frames, method(self, function() {
            // Always start combat after the first walk
            if (game_rounds == 1) {
                start_event(GameState.COMBAT)
            } else {
                start_random_event()
            }
        }))
        
        return
    } else if (game_state == GameState.BALANCE) {
        var multi_add = is_perk_active("tippingTheScales") ? 3 : 2
        
        strength = balance_turn == 1 ? strength + (turn_strength * multi_add) : strength - (turn_strength * 2) 
        wisdom = balance_turn == 1 ? wisdom + (turn_fireball * multi_add) : wisdom - (turn_fireball * 2) 
        endurance = balance_turn == 1 ? endurance + (turn_endurance * multi_add) : endurance - (turn_endurance * 2) 
        stamina = balance_turn == 1 ? stamina + (turn_stamina * multi_add) : stamina - (turn_stamina * 2) 
        inteligence = balance_turn == 1 ? inteligence + (turn_intelligence * multi_add) : inteligence - (turn_intelligence * 2)
		
		if (turn_strength) {
			var stat = instance_create_depth(32, 55, -4, obj_stat);
			stat.type = TokenType.STRENGTH;
		}
		if (turn_endurance) {
			var stat = instance_create_depth(32, 75, -4, obj_stat);
			stat.type = TokenType.ENDUREANCE;
		}
		if (turn_stamina) {
			var stat = instance_create_depth(32, 95, -4, obj_stat);
			stat.type = TokenType.STAMINA;
		}
		if (turn_fireball) {
			var stat = instance_create_depth(32, 115, -4, obj_stat);
			stat.type = TokenType.WISDOM;
		}
		if (turn_intelligence) {
			var stat = instance_create_depth(32, 135, -4, obj_stat);
			stat.type = TokenType.INTELIGENCE;
		}
        
        if (balance_turn == 1) {
            start_event(GameState.BALANCE)
			with(obj_event_bg) image_index = 1;
            show_activated_perk("tippingTheScales")
        } else {
            balance_turn = 0
			with(obj_event_bg) state = 1;
            // Balance counts two rounds, remove one here
            game_rounds--
            call_later(20, time_source_units_frames, method(self, function() {
                start_random_event()
            }))
        }
        
        return
    }
    
    // PLACE ALL COMBAT RELATED CODE BELOW VVVVVVVVVVVVVVVVVVVVV
	var max_shield_row = 9;
	var shield_count = 0;
	var row = 0;
    
	if (is_perk_active("supplements")) {
		var activate = false;
		repeat(turn_endurance) {
			if (random(2) < 1) {
				turn_endurance ++;
				activate = true;
			}
		}
		if (activate) show_activated_perk("supplements")
	}
    
    if (is_perk_active("ironMuscles")) {
        turn_endurance += floor(turn_strength / 5)
		if (floor(turn_strength / 5) > 0) show_activated_perk("ironMuscles");
    }
	
    if (is_perk_active("shieldBash")) {
        turn_strength += floor(turn_endurance / 5)
		if (floor(turn_endurance / 5) > 0) show_activated_perk("shieldBash");
    }

    if (is_perk_active("ironPlate")) {
        turn_endurance += 1
        show_activated_perk("ironPlate", true)
    }

    if (!instance_exists(enemy)) {
        return;
    }
    
    // Apply tokens for player's turns
    repeat(turn_endurance) {
		var shield = instance_create_depth(room_width / 2 + choose(-1, 1), room_height + 16, - 5, obj_shield);
		if (shield_count == max_shield_row) {
			row ++;
			shield_count = 0;
		}
		shield.row = row;
		shield_count++;
        
        call_later(5 * shield_count + row * 4, time_source_units_frames, function() {
            audio_play_sound(sfx_shield, 1, false, 1, 0, 0.5)
        })
	}

    enemy.pending_slash = turn_strength;
    enemy.pending_fireball = turn_fireball;
    enemy.alarm[0] = 15
}

player_dead = false

function spawn_token(token_type, ang = random(360), len = random_range(0, 22), spd = 0, dir = 0) {
    if (player_dead && token_type != TokenType.BASIC_QUIT) && (player_dead && token_type != TokenType.BASIC_RESTART) && (player_dead && token_type != TokenType.BASIC_SCREENSHOT) {
        return
    }
    
    var token = instance_create_depth(room_width / 2 + lengthdir_x(len, ang), room_height / 2 + lengthdir_y(len, ang), 0, obj_token);
    token.type = token_type
	
	if (spd > 0) {
		token.speed = spd;
		token.direction = dir;
	}
}

mouse_xprevious = mouse_x;
mouse_yprevious = mouse_y;

//////////////////////////////////////////
/// DEATH
//////////////////////////////////////////

death_amount = 0;   // 0 - 1 tint strength
death_color  = [0.8, 0.0, 0.1]; // rgb
impact_timer = 0;   // in frames

game_start_timestamp = current_time
game_duration = 0

function take_damage(dmg) {
    player_hp -= dmg
	
    // when player enters 1 HP it activates sac dagger
	if (is_perk_active("sacDagger")) and (player_hp = 1) {
		show_activated_perk("sacDagger", true)
	}

    if (is_perk_active("voodooDoll")) {
        inteligence += dmg
		var stat = instance_create_depth(32, 135, -4, obj_stat);
		stat.type = TokenType.INTELIGENCE;
        show_activated_perk("voodooDoll", true)
    }

    if (is_perk_active("heavyWeight") && global.perk_state.heavyWeight.amount < 6) {
		global.perk_state.heavyWeight.amount ++;
        player_max_hp += 1;
        show_activated_perk("heavyWeight", true)
    }
	
	var iteration = dmg;
	repeat(dmg) {
		var stat = instance_create_depth(44 + (player_hp+iteration - 1)%8 * 11, room_height / 2 - 10 + floor((player_hp+iteration - 1)/8) * 20, -4, obj_stat);
		stat.type = 0;
		stat.damage = true;
		iteration --;
	}
    
    if (player_hp <= 0) {
        if (is_perk_active("secondChance") && !global.perk_state.secondChance.used_up) {
            global.perk_state.secondChance.used_up = true
            show_activated_perk("secondChance")
            player_hp = 1
            return
        }
        
        player_dead = true

        var seconds = (current_time - game_start_timestamp) / 1000
        var total_minutes = floor(seconds / 60)
        var total_seconds = floor(seconds % 60)

        if (total_minutes > 0) {
            game_duration = string("{0}min {1}s", total_minutes, total_seconds)
        } else {
            game_duration = string("{0}s", seconds)
        }
        
        call_later(30, time_source_units_frames, method(self, function() {
            start_event(GameState.OVER)
        }))
    }
}

//////////////////////////////////////////
/// GAME STATE
//////////////////////////////////////////

enum GameState {
    // Transition to next level and add one skill point 
    WALK, 
    // Combat, normal & boss (boss has its own flag)
    COMBAT,
    // Choose between two random items
    // ADD 2 points to something, remove two points from something else
    BALANCE,
    // Choose if you full-heal, or gain a WALK,
    FOUNTAIN,
    // Player gets to choose between two random game events (COMBAT, CHEST, BALANCING, FORK, WALK, FOUNTAIN)
    FORK,
    // Game over screen
    OVER,
    // Choose between 3 random perks
    PERK,
    // Start of the game, contains random starting hands (and 1 default aka PURE)
    START
}

balance_turn = 0
queue_bossfight = false

// Place code initiating an event HERE, spawning enemy, creating choice, etc
function start_event(state_type, options = { is_crossroads: false }) {
	with(obj_token) instance_destroy();
    spawn_barier( state_type == GameState.COMBAT ? min(144 + game_rounds * 2, 200) : 144)
    
    game_state = state_type
    game_rounds++
    player_turn = 0

    time_stopped_used = false
    
    // First fight after these specific rounds will be a bossfight
    if (game_rounds == 35 || game_rounds == 50 || game_rounds == 65 || game_rounds == 80 || game_rounds == 120 || game_rounds > 200) {
        queue_bossfight = true
    }
    
    switch(game_state) {
        case GameState.COMBAT:
            log("=== COMBAT ===")
			
			if (is_perk_active("tarotDeck")) {
                obj_control.inteligence = irandom(global.perk_state.tarotDeck.max_int);
				var stat = instance_create_depth(32, 135, -4, obj_stat);
				stat.type = TokenType.INTELIGENCE;
                show_activated_perk("tarotDeck")
            }
            
            // Spawn
            enemy = instance_create_depth(x + window_get_width() / 2, y + window_get_height() / 2, 0, obj_enemy)
            
            // Code that runs at the end of the combat
            enemy.death_callback = method({ inst: id }, function () {
                call_later(1, time_source_units_seconds, method({ inst }, function() {
                    if (is_perk_active("twoToTwo")) {
                        inst.heal(2) 
                        show_activated_perk("twoToTwo")
                    }

                    // Crossroads gives player a FORK with WALK or FULL_HEAL
                    // always after each combat. We just need to queue crossroads
                    if (is_perk_active("crossroads")) {
                        inst.start_event(GameState.FORK, { is_crossroads: true })
                        show_activated_perk("crossroads")
                    } else {
                        inst.start_event(GameState.WALK)
                    }
                    
                    inst.stats.enemies_killed += 1
                    
                    // VVVVVVV BALANCE HERE VVVVVVVVV
                    if (inst.game_rounds > 12 && inst.game_rounds <= 30) {
                        global.enemy_pool = [
                            EnemyType.MANTICORE,
                            EnemyType.FIRELORD,
                            EnemyType.CLOUD_MONKEY,
                            EnemyType.NIGHTMARE,
							EnemyType.FISH,
                        ]
                    } else if (inst.game_rounds > 35 && inst.game_rounds <= 50) {
                        global.enemy_attacks[EnemyType.BABY].hp = 6
                        global.enemy_attacks[EnemyType.BABY].attacks = [3, 3]

                        global.enemy_attacks[EnemyType.GIANT].attacks = [1, 2, 3, 4, 5]
                        global.enemy_attacks[EnemyType.GIANT].hp = 12

                        global.enemy_attacks[EnemyType.NIGHTMARE].attacks = [0,0,6]
                        global.enemy_attacks[EnemyType.NIGHTMARE].hp = 16
						global.enemy_attacks[EnemyType.NIGHTMARE].tokens = 7

                        global.enemy_attacks[EnemyType.CLOUD_MONKEY].clouds = 13

                        global.enemy_pool = [
                            EnemyType.BABY,
                            EnemyType.GIANT,
                            EnemyType.FIRELORD,
                            EnemyType.CLOUD_MONKEY,
                            EnemyType.NIGHTMARE,
                            EnemyType.LEECH,
                            EnemyType.THORNS,
                            EnemyType.BORDERLESS,
                        ]
                    } else if (inst.game_rounds > 50 && inst.game_rounds <= 85) {
                        global.enemy_attacks[EnemyType.GIANT].attacks = [2, 3, 4, 5, 6, 7, 8, 9]
                        global.enemy_attacks[EnemyType.GIANT].hp = 25

						global.enemy_attacks[EnemyType.NIGHTMARE].tokens = 8
                        global.enemy_attacks[EnemyType.NIGHTMARE].attacks = [3, 2, 3, 0]
						global.enemy_attacks[EnemyType.NIGHTMARE].hp = 18

						global.enemy_attacks[EnemyType.FISH].bubbles = 3
						global.enemy_attacks[EnemyType.FISH].hp = 15

                        global.enemy_attacks[EnemyType.CLOUD_MONKEY].hp = 19
                        global.enemy_attacks[EnemyType.CLOUD_MONKEY].attacks = [3, 2, 2, 0]

                        global.enemy_attacks[EnemyType.FIRELORD].hp = 15
                        global.enemy_attacks[EnemyType.FIRELORD].attacks = [4, 2, 0]

                        global.enemy_attacks[EnemyType.THORNS].attacks = [3, 0, 3, 3, 0]
                        global.enemy_attacks[EnemyType.THORNS].hp = 17
                        
                        global.enemy_attacks[EnemyType.LEECH].hp = 11

                        global.enemy_pool = [
                            EnemyType.BABY,
							EnemyType.FISH,
                            EnemyType.MANTICORE,
                            EnemyType.GIANT,
                            EnemyType.FIRELORD,
                            EnemyType.CLOUD_MONKEY,
                            EnemyType.NIGHTMARE,
                            EnemyType.LEECH,
                            EnemyType.THORNS,
                            EnemyType.SPLIT_SCREEN,
							EnemyType.TRIDENT,
                        ]
                    } else if (inst.game_rounds > 85 && inst.game_rounds <= 140) {
                        global.enemy_attacks[EnemyType.GIANT].attacks = [1, 2, 3, 4, 5, 6, 7, 8, 9]
                        global.enemy_attacks[EnemyType.GIANT].hp = 34

						global.enemy_attacks[EnemyType.NIGHTMARE].tokens = 9
						global.enemy_attacks[EnemyType.NIGHTMARE].hp = 20
						global.enemy_attacks[EnemyType.NIGHTMARE].attacks = [4, 4, 4, 0]

						global.enemy_attacks[EnemyType.FISH].bubbles = 4
						global.enemy_attacks[EnemyType.FISH].hp = 20

						global.enemy_attacks[EnemyType.TRIDENT].tridents_spawn = 8
						global.enemy_attacks[EnemyType.TRIDENT].hp = 18

                        global.enemy_attacks[EnemyType.CLOUD_MONKEY].hp = 20
                        global.enemy_attacks[EnemyType.CLOUD_MONKEY].clouds = 20
                        global.enemy_attacks[EnemyType.CLOUD_MONKEY].attacks = [3, 2, 4, 0]

                        global.enemy_attacks[EnemyType.FIRELORD].hp = 18
                        global.enemy_attacks[EnemyType.FIRELORD].attacks = [5, 4, 0]

                        global.enemy_attacks[EnemyType.BABY].hp = 10
                        global.enemy_attacks[EnemyType.BABY].attacks = [4, 4]

                        global.enemy_attacks[EnemyType.LEECH].leech = 2
                        global.enemy_attacks[EnemyType.LEECH].hp = 14

                        global.enemy_attacks[EnemyType.BORDERLESS].hp = 14
                        global.enemy_attacks[EnemyType.BORDERLESS].attacks = [1, 4, 2, 4, 1, 0]

                        global.enemy_attacks[EnemyType.SPLIT_SCREEN].hp = 12

                        global.enemy_pool = [
							EnemyType.FISH,
                            EnemyType.FIRELORD,
                            EnemyType.CLOUD_MONKEY,
                            EnemyType.NIGHTMARE,
                            EnemyType.THORNS,
                            EnemyType.SPLIT_SCREEN,
							EnemyType.TRIDENT,
							EnemyType.GIANT,
							EnemyType.LUTE,
                            EnemyType.BORDERLESS,
                        ]
                    } else if (inst.game_rounds > 140 && inst.game_rounds <= 200) {
                        global.enemy_attacks[EnemyType.SPLIT_SCREEN].attacks = [3, 4, 0, 2, 0]
                        global.enemy_attacks[EnemyType.SPLIT_SCREEN].hp = 25

                        global.enemy_attacks[EnemyType.FISH].bubbles = 5
						global.enemy_attacks[EnemyType.FISH].hp = 22

						global.enemy_attacks[EnemyType.TRIDENT].tridents_spawn = 9
						global.enemy_attacks[EnemyType.TRIDENT].hp = 20

                        global.enemy_attacks[EnemyType.LEECH].leech = 3

						global.enemy_attacks[EnemyType.NIGHTMARE].hp = 18
						global.enemy_attacks[EnemyType.NIGHTMARE].tokens = 10
						global.enemy_attacks[EnemyType.NIGHTMARE].attacks = [4, 5, 4, 0]


                        global.enemy_attacks[EnemyType.BORDERLESS].hp = 20
                        global.enemy_attacks[EnemyType.BORDERLESS].attacks = [2, 5, 3, 5, 1, 0]

                        global.enemy_attacks[EnemyType.CLOUD_MONKEY].hp = 20
                        global.enemy_attacks[EnemyType.CLOUD_MONKEY].clouds = 24
                        global.enemy_attacks[EnemyType.CLOUD_MONKEY].attacks = [4, 2, 4, 0]

                        global.enemy_attacks[EnemyType.BABY].hp = 14
                        global.enemy_attacks[EnemyType.BABY].attacks = [5, 5]

                        global.enemy_attacks[EnemyType.FIRELORD].attacks = [6, 5, 0]

                        global.enemy_pool = [
							EnemyType.FISH,
                            EnemyType.FIRELORD,
                            EnemyType.CLOUD_MONKEY,
                            EnemyType.NIGHTMARE,
                            EnemyType.THORNS,
                            EnemyType.SPLIT_SCREEN,
							EnemyType.TRIDENT,
							EnemyType.GIANT,
							EnemyType.LUTE,
                            EnemyType.BORDERLESS,
                            EnemyType.LEECH,
                            EnemyType.BABY,
                        ]
                    }
                }))
            })

            start_player_turn()
            
            break 
        
        case GameState.WALK:
            log("=== WALK ===")
            turn_finished = false
			
			instance_create_depth(room_width / 2, room_height / 2, 100, obj_levelup_bg);
			
			var tdist = 24;
			if (is_perk_active("twoToTwo")) tdist = 48;
            
            spawn_token(TokenType.STRENGTH, 90, tdist, 4, 90)
            spawn_token(TokenType.STAMINA, 18, tdist, 4, 18)
            spawn_token(TokenType.WISDOM, 234, tdist, 4, 234)
            if (!is_perk_active("twoToTwo")) or (is_perk_active("twoToTwo") and (endurance < 2)) {
                spawn_token(TokenType.ENDUREANCE, 162, tdist, 4, 162)
            }
            spawn_token(TokenType.INTELIGENCE, 306, tdist, 4, 306)
            
            break
        
        case GameState.FORK:
            log("=== FORK ===")
            turn_finished = false
			with(tunnel_background) fork = true;

            var fork_tokens = undefined

            if (options.is_crossroads) {
                fork_tokens = [
                    get_event_token(GameState.WALK),
                    TokenType.EVENT_FULL_HEAL
                ]
            } else {
                var spawned = get_fork_options()
                fork_tokens = [
                    get_event_token(spawned[0]),
                    get_event_token(spawned[1]),
                ]
            }

            spawn_token(fork_tokens[0], 40, 96, 2, 270)
            spawn_token(fork_tokens[1], 140, 96, 2, 270)
            
            break
        
        case GameState.BALANCE:
            log("=== BALANCE ===")
            turn_finished = false
            balance_turn++

            if(balance_turn == 1 || balance_turn == 2 && strength >= 2) spawn_token(TokenType.STRENGTH, 0, 100, 3, 90 + (balance_turn - 1) * 180)
            
            var capped = is_perk_active("twoToTwo");
            if((balance_turn == 1 && (!capped || endurance == 2)) || (balance_turn == 2 && (capped ? endurance == 0 : endurance >= 2))) {
                spawn_token(TokenType.ENDUREANCE, 0, 50, 3, 90 + (balance_turn - 1) * 180)
            }
                
            if(balance_turn == 1 || balance_turn == 2 && wisdom >= 2) spawn_token(TokenType.WISDOM, 0, 0, 4.5, 90 + (balance_turn - 1) * 180)
            if(balance_turn == 1 || balance_turn == 2 && stamina >= 2) spawn_token(TokenType.STAMINA, 180, 50, 3, 90 + (balance_turn - 1) * 180)
            if(balance_turn == 1 || balance_turn == 2 && inteligence >= 2) spawn_token(TokenType.INTELIGENCE, 180, 100, 3, 90 + (balance_turn - 1) * 180)
			
			if (!instance_exists(obj_event_bg)) or (instance_exists(obj_event_bg) and (obj_event_bg.state = 1)) {
				var bg = instance_create_depth(room_width / 2, room_height / 2, 100, obj_event_bg);
				bg.image_index = 0;
			}
                
            break
        
        case GameState.FOUNTAIN:
            log("=== FOUNTAIN ===")
            turn_finished = false
            spawn_token(TokenType.EVENT_WALK, 40, 96, 2, 270)
            if (is_perk_active("rest")) {
                show_activated_perk("rest")
                spawn_token(TokenType.EVENT_FULL_HEAL, 90, 128, 2, 90)
            }
			spawn_token(TokenType.EVENT_HEAL, 140, 96, 2, 270)
			//heal(1)
			var bg = instance_create_depth(room_width / 2, room_height / 2, 100, obj_event_bg);
			bg.image_index = 2;
            
            break
        
        case GameState.PERK:
            log("=== PERK SELECTION ===")
            turn_finished = false
            instance_create_depth(room_width / 2, room_height / 2, 100, obj_chest);
			spawn_token(TokenType.EVENT_KEY, random(360), 0, random_range(2,4), random(360));
			
            break

        case GameState.START:
            log("=== STARTING HAND ===")

            var start_options = array_shuffle([
                "perk",
                "strong",
                "deal", 
                "anger", 
                "timeout",
            ])

            for (var i = 0; i < 3; i++) {
                call_later(10 * i, time_source_units_frames, method({ i, start_options }, function() {
                    instance_create_depth(room_width / 2, 200 + i * 50, 1, obj_start_item, {
                        type: i == 2 
                            ? "default"
                            : start_options[i]
                    })
                }))
            }
        break
        
        case GameState.OVER:
            log("=== GAME OVER ===")
            with(obj_token) { instance_destroy() }
            with(obj_enemy) { 
                turn_count = 0
                enemy_attacks = [0] 
            }
            audio_play_sound(sfx_death, 1, false, 1)
            spawn_token(TokenType.BASIC_RESTART, 0, 20)
            spawn_token(TokenType.BASIC_QUIT, 180, 20)            
            spawn_token(TokenType.BASIC_SCREENSHOT, 270, 5)
                
        break
        
        default:
            log("=== UNKNOWN EVENT ===")
            throw string("Bro tried to use {0} as an event", game_state)
    }
}

function start_random_event() {
    var result = get_random_weighted_event()
    start_event(result)
}

function spawn_barier(radius = 144) {
    with(obj_barier) instance_destroy()
    
    var offset = 2;
    for (var i = 0; i < 360 / offset; i ++) {
    	var barier = instance_create_depth(room_width / 2 + lengthdir_x(radius, i * offset),room_height / 2+lengthdir_y(radius, i * offset),-1000,obj_barier)
    	barier.image_angle = i * offset;
        barier.radius = radius
		
		if (i % 30 = 0) {
			barier.can_thorn = true;
		}
    }
}

/// START OF THE GAME - always walk VvvvvV
start_event(has_beat_final_boss ? GameState.START : GameState.WALK)