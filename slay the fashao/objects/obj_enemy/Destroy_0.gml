if (type == EnemyType.CLOUD_MONKEY) {
	with(obj_cloud) {
		gone = true;
	}
}

if (type == EnemyType.THORNS) {
	with(obj_barier) {
		thorned = false;
	}
}

if (type == EnemyType.SPLIT_SCREEN) {
	with(obj_screen_slash) {
		gone = true;
	}
}

if (type == EnemyType.LEECH) {
	obj_control.strength = player_strength
	obj_control.endurance = player_endurance
	obj_control.stamina = player_stamina
	obj_control.wisdom = player_wisdom
	obj_control.inteligence = player_inteligence
}

if (is_perk_active("perfection")) {
	global.perk_state.perfection.active = false;
}

if (is_perk_active("baterry")) {
	global.perk_state.baterry.conserved_stamina = 0;
}

if (is_perk_active("vampirism")) {
    obj_control.heal(1)
		show_activated_perk("vampirism")
}

if (is_final_bossfight) {
    obj_control.is_endgame = true
		obj_control.has_beat_final_boss = true

		ini_open("data.ini")
		ini_write_real("stats", "has_beat_final_boss", 1)
		ini_close()
}

if (obj_control.is_endgame) {
	obj_control.stats.enemies_killed_heaven += 1
}

if (death_callback)
    death_callback()
	
if (is_perk_active("pandorasBox")) and (global.perk_state.pandorasBox.first_combat = false) {
	global.perk_state.pandorasBox.first_combat = true;
}
