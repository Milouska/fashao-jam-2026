var shake = 0;
if (activate_cd > 0) shake = 4;

var a = image_alpha;

if (selected) {
	var bow_active = false;
	with(obj_enemy) {
		if (enemy_hp < max_enemy_hp) bow_active = true;
	}

	if (perk.id = "sacDagger" and obj_control.player_hp != 1) a = 0.5;
	if (perk.id = "pray" and global.perk_state.pray.count != 4) a = 0.5;
	
	if (perk.id = "secondChance" and global.perk_state.secondChance.used_up)
	or (perk.id = "pandorasBox" and global.perk_state.pandorasBox.first_combat = false) 
	or (perk.id = "longBow" and bow_active)
	or (perk.id = "perfection" and !global.perk_state.perfection.active) {
	    a = 0.5;
	}
	
	if (activate_cd > 0 || obj_control.game_state == GameState.OVER) a = 1;
}


var col = c_white;
if (obj_control.is_endgame) col = c_black;

draw_sprite_ext(spr_perk, perk.index, x + activate_x + random_range(-shake, shake), y + random_range(-shake, shake), image_xscale, image_yscale, 0, col, a);

if (perk.id == "tarotDeck" && selected) {
	draw_text_color(x+12 + activate_x, y - 4, global.perk_state.tarotDeck.max_int, obj_control.inteligence_col, obj_control.inteligence_col, obj_control.inteligence_col, obj_control.inteligence_col, 1);
}

if (perk.id == "heavyWeight" && selected) {
	draw_text_color(x+12 + activate_x, y - 4, global.perk_state.heavyWeight.amount, obj_control.strength_col, obj_control.strength_col, obj_control.strength_col, obj_control.strength_col, 1);
}

if (perk.id == "poisonFlask" && selected) {
	var turn = 0;
	if (instance_exists(obj_enemy)) turn = obj_control.player_turn;
	draw_text_color(x+12 + activate_x, y - 4, turn, obj_control.stamina_col, obj_control.stamina_col, obj_control.stamina_col, obj_control.stamina_col, 1);
}

if (perk.id == "baterry" && selected) {
	draw_text_color(x+12 + activate_x, y - 4, string(global.perk_state.baterry.conserved_stamina/60) + "s", obj_control.stamina_col, obj_control.stamina_col, obj_control.stamina_col, obj_control.stamina_col, 1);
}

if (perk.id == "pray" && selected) {
    // Count is indexed, so goes 0 - 4. Add one to make it human readable
    draw_text_color(x+12 + activate_x, y - 4, string(global.perk_state.pray.count + 1), obj_control.wisdom_col, obj_control.wisdom_col, obj_control.wisdom_col, obj_control.wisdom_col, 1)
}