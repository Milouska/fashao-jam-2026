// ORDER MUST MATCH THE ORDER OF SPRITES IN spr_perk
function default_perk_list() {
    return [
        "twoToTwo",             // ✅
        "tippingTheScales",     // ✅
        "crazyToad",            // ✅
        "sacDagger",            // ✅
        "pray",                 // ✅
        "pandorasBox",          // ✅
        "tarotDeck",            // ✅
        "twoRings",             // ✅
        "vampirism",            // ✅
        "supplements",          // ✅
        "wizardHat",            // ✅
        "ironMuscles",          // ✅
        "shieldBash",           // ✅
        "longBow",              // ✅
        "potionOfHealth",       // ✅
        "crossroads",           // ✅
        "secondChance",         // ✅
        "looting",              // ✅
        "twoItems",             // ✅
        "lamp",                 // ✅
        "odurawaz",
        "imbalance",            // ✅
        "displace",             // ✅
        "midas",                // ✅
        "poisonFlask",          // ✅
        "ironPlate",            // ✅ untested
        "dreamcatcher",         // ✅ untested
        "sushi",			    // ✅
        "adaptation",           // ✅ untested
        "thorns",			    // ✅
        "perfection",			// ✅
        "voodooDoll",           // ✅ untested
        "target",			    //K
        "heavyWeight",          // ✅ untested
        "rest",                 // ✅ untested
        "baterry",			    // ✅
        "reroll",			    // ✅
        "electrolytes",			// ✅
        "bigBrain"              // ✅ untested
    ]
}

global.perk_list = default_perk_list()
global.active_perks = []
global.hovered_perk = undefined

// if perk needs a state, place it here
function default_perk_state() {
    return {
        "secondChance": { used_up: false },
    	"pandorasBox": { first_combat: true },
    	"tarotDeck": { max_int: 0 },
        "pray": { count: 0 },
        "heavyWeight": { amount: 0 },
		"perfection": { active: false },
		"baterry": { conserved_stamina: 0 },
    }
}

global.perk_state = default_perk_state()

function add_perk(perk_id) {
    if (array_get_index(global.active_perks, perk_id) > -1) {
        log("PERK IS ALREADY IN USE")
        return
    }
    
    array_push(global.active_perks, perk_id)
    array_delete(global.perk_list, array_get_index(global.perk_list, perk_id), 1)
    
    // One time code for when perk becomes active
    switch(perk_id) {
        case "twoToTwo":
            obj_control.player_max_hp += 2
            obj_control.endurance = min(2, obj_control.endurance)
			var stat = instance_create_depth(32, 75, -4, obj_stat);
			stat.type = TokenType.ENDUREANCE;
			
            break
        
        case "potionOfHealth":
            obj_control.player_max_hp += 4
            obj_control.heal(4)
            break

        case "imbalance":
            var a_token_pool = array_shuffle([
                TokenType.STRENGTH,
                TokenType.ENDUREANCE,
                TokenType.STAMINA,
                TokenType.WISDOM,
                TokenType.INTELIGENCE
            ])

            var a_first_key = get_token_name(a_token_pool[0])
            var a_first_val = struct_get(obj_control, a_first_key)
            struct_set(obj_control, a_first_key, a_first_val * 2)

            var a_second_key = get_token_name(a_token_pool[1])
            var a_second_val = struct_get(obj_control, a_second_key)
            struct_set(obj_control, a_second_key, round(a_second_val / 2))
			
			var index = 0;
			repeat(2) {
				switch(a_token_pool[index]) {
					case 0:
						var stat = instance_create_depth(32, 55, -4, obj_stat);
						stat.type = TokenType.STRENGTH;
					break;
					case 1:
						var stat = instance_create_depth(32, 75, -4, obj_stat);
						stat.type = TokenType.ENDUREANCE;
					break;
					case 2:
						var stat = instance_create_depth(32, 95, -4, obj_stat);
						stat.type = TokenType.STAMINA;
					break;
					case 3:
						var stat = instance_create_depth(32, 115, -4, obj_stat);
						stat.type = TokenType.WISDOM;
					break;
					case 4:
						var stat = instance_create_depth(32, 135, -4, obj_stat);
						stat.type = TokenType.INTELIGENCE;
					break;
					}
				index ++;
			}

            break

        case "displace":
            var b_token_pool = array_shuffle([
                TokenType.STRENGTH,
                TokenType.ENDUREANCE,
                TokenType.STAMINA,
                TokenType.WISDOM,
                TokenType.INTELIGENCE
            ])

            var b_first_key = get_token_name(b_token_pool[0])
            var b_first_val = struct_get(obj_control, b_first_key)

            var b_second_key = get_token_name(b_token_pool[1])
            var b_second_val = struct_get(obj_control, b_second_key)

            struct_set(obj_control, b_first_key, b_second_val)
            struct_set(obj_control, b_second_key, b_first_val)
			
			var index = 0;
			repeat(2) {
				switch(b_token_pool[index]) {
					case 0:
						var stat = instance_create_depth(32, 55, -4, obj_stat);
						stat.type = TokenType.STRENGTH;
					break;
					case 1:
						var stat = instance_create_depth(32, 75, -4, obj_stat);
						stat.type = TokenType.ENDUREANCE;
					break;
					case 2:
						var stat = instance_create_depth(32, 95, -4, obj_stat);
						stat.type = TokenType.STAMINA;
					break;
					case 3:
						var stat = instance_create_depth(32, 115, -4, obj_stat);
						stat.type = TokenType.WISDOM;
					break;
					case 4:
						var stat = instance_create_depth(32, 135, -4, obj_stat);
						stat.type = TokenType.INTELIGENCE;
					break;
					}
				index ++;
			}

            break

        case "midas":
            with(obj_control) {
                strength = 0
                endurance = 0
                stamina = 0
                wisdom = 0
                inteligence = 0
            }
			
			var stat = instance_create_depth(32, 55, -4, obj_stat);
			stat.type = TokenType.STRENGTH;
			var stat = instance_create_depth(32, 75, -4, obj_stat);
			stat.type = TokenType.ENDUREANCE;
			var stat = instance_create_depth(32, 95, -4, obj_stat);
			stat.type = TokenType.STAMINA;
			var stat = instance_create_depth(32, 115, -4, obj_stat);
			stat.type = TokenType.WISDOM;
			var stat = instance_create_depth(32, 135, -4, obj_stat);
			stat.type = TokenType.INTELIGENCE;

            var list = variable_clone(global.perk_list)

            log(list)

            for (var i = 0; i < array_length(list); i++) {
                call_later(4 * i, time_source_units_frames, method({ i, list, x, y }, function() {
                    var inst = instance_create_depth(x, y, 0, obj_perk)
                    var perk_id = list[i]
                    inst.selected = true
                    inst.perk = {
                        id: perk_id,
                        index: array_get_index(default_perk_list(), perk_id)
                    }

                    inst.target_x = get_perk_target_x(0)
                    inst.target_y = get_perk_target_y(0)
                    
                    add_perk(list[i])
                }))
            }

            break;
    }
}

function is_perk_active(perk_id) {
    return array_get_index(global.active_perks, perk_id) > -1
}

function get_random_perk() {
    // Collect all existing already spawned perk ids making sure we don't spanw duplicates
    var existing_perk_ids = []
    with(obj_perk) {
        if (instance_count > 1 && struct_exists(self, "perk")) {
            array_push(existing_perk_ids, perk.id)
        }
    }

    var available = array_filter(global.perk_list, method({ existing_perk_ids }, function(perk_id) {
        return !array_contains(global.active_perks, perk_id) && !array_contains(existing_perk_ids, perk_id)
    }))

    if (array_length(available) == 0) {
        return undefined
    }
    
    var perk_id = array_choose(available)
    var index = array_get_index(default_perk_list(), perk_id)
    
    return {
        id: perk_id,
        index,
    }
}

function show_activated_perk(perk_id, dream = false) {
    if (is_undefined(perk_id) || !array_contains(global.active_perks, perk_id)) {
        log("Attempted to activate invalid perk")
    }

    with(obj_perk) {
        if (perk_id == perk.id) {
            activated = true;
        }
		
		if (perk.id = "dreamcatcher" and dream) {
			activated = true;
		}
    }

    if (is_perk_active("dreamcatcher") && obj_control.game_state == GameState.COMBAT) and dream {
		with(obj_enemy) {
	        enemy_hp -= 1;
	        enemy_shake = 32;
		}
    }
}

function get_perk_target_x(by = -1) {
    return 640 - 48 - 32 * floor((array_length(global.active_perks) + by) / 9);
}

function get_perk_target_y(by = -1) {
    return 72 + (array_length(global.active_perks) + by) * 32 - 32 * 9 * floor((array_length(global.active_perks) + by) / 9);
}
