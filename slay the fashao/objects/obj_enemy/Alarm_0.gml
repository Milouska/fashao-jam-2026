var dmg = pending_slash > 0 
    ? dmg_strength
    : dmg_fireball

var str_mult = 1;
var wis_mult = 1;

if (is_perk_active("sacDagger") && obj_control.player_hp <= 3) {
    str_mult += 1;
		show_activated_perk("sacDagger")
}
if (is_perk_active("wizardHat")) {
    wis_mult += 1;
		show_activated_perk("wizardHat")
}


if (pending_slash > 0) {
	var ang = random(360);
	var len = random_range(0,48);
	var slash = instance_create_depth(x + lengthdir_x(len, ang), y + lengthdir_y(len, ang), -5, obj_slash);
	slash.image_xscale = choose(-1, 1);
	var missed = false;
	if (is_perk_active("wizardHat") and random(2) < 1) missed = true;
	if (missed) slash.missed = true;
	
	call_later(10, time_source_units_frames, method({ inst: id, dmg, str_mult, missed }, function() {
		if (instance_exists(inst)) {
	        if (!inst.bubble_barrier) {
				if (missed) {
					instance_create_depth(room_width / 2 + random_range(-32, 32), room_height / 2 + random_range(-32, 32), -100, obj_miss);
				} else {
		            inst.enemy_hp -= dmg * str_mult;
		            obj_control.stats.damage_given += dmg * str_mult
		            if (inst.is_final_bossfight) {
		                obj_control.stats.damage_final_boss += dmg * str_mult
		                obj_control.increase_heaven_volume(dmg * str_mult / inst.max_enemy_hp)
		            }
				}
	        }else {
	            audio_play_sound(sfx_bubble_damage, 4, false, 1, 0, random_range(0.8, 1.2));
	            inst.bubble_shake = 20;
	        }
	        if (inst.enemy_hp <= 0) {
	            inst.enemy_state = EnemyState.DEATH;
	        }
	        inst.enemy_shake = 24;
		}
    }))
	pending_slash = approach(pending_slash, 0, 1);
    alarm[0] = 15;
} else if (pending_fireball > 0) {
	var ang = random_range(30, 60);
	var len = 600;
	var spd = 50;
	var fireball = instance_create_depth(x + lengthdir_x(len, ang), y + lengthdir_y(len, ang), -5, obj_fireball);
	fireball.spd = spd;
	call_later(len / spd, time_source_units_frames, method({ inst: id, dmg, wis_mult }, function() {
		if (instance_exists(inst)) {
	        if (!inst.bubble_barrier) {
	            inst.enemy_hp -= dmg * wis_mult;
	            obj_control.stats.damage_given += dmg * wis_mult
	            inst.enemy_shake = 24;
            
	            if (inst.is_final_bossfight) {
	                obj_control.stats.damage_final_boss += dmg * wis_mult
	                obj_control.increase_heaven_volume(dmg * wis_mult / inst.max_enemy_hp)
	            }
	        }else {
	            audio_play_sound(sfx_bubble_damage, 4, false, 1, 0, random_range(0.8, 1.2));
	            inst.bubble_shake = 40;
	        }
	        if (inst.type = EnemyType.FIRELORD) {
	            call_later(2, time_source_units_seconds, function() {
	                audio_play_sound(sfx_enemy_firelord_laugh, 10, false, 0, 0, random_range(0.8, 1.2));
	            })
	            inst.enemy_hp += dmg * wis_mult;
	            obj_control.stats.damage_given -= dmg * wis_mult;
	        }
	        if (inst.enemy_hp <= 0) {
	            inst.enemy_state = EnemyState.DEATH;
	        }

	        inst.enemy_shake = 32;
			
		}
		with(obj_camera) {
	            vshake = 64;
	            hshake = 64;
	        }

		obj_control.impact_timer = 8;
    }))
	pending_fireball = approach(pending_fireball, 0, 1);
    alarm[0] = 30;
} else {
    // Player's turn ended, enemy got hit. Now enemy's turn begins
	if (enemy_attacks[turn_count] > 0) and (enemy_hp > 0) and (obj_control.player_hp > 0) {
	    call_later(0.78, time_source_units_seconds, method(self, function() {
	        audio_play_sound(sfx_enemy_attack, 1, false)
	    }))
	}
    
    call_later(1, time_source_units_seconds, method(self, function() {
        enemy_state = EnemyState.ATTACK;
        attacked = false
    }))
}