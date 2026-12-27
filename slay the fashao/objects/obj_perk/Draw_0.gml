var shake = 0;
if (activate_cd > 0) shake = 4;

var a = image_alpha;

if (selected) {
	var bow_active = true;
	with(obj_enemy) {
		if (enemy_hp = max_enemy_hp) bow_active = false;
		show_debug_message(bow_active)
	}

	if (perk.id = "secondChance" and global.perk_state.secondChance.used_up)
	or (perk.id = "pandorasBox" and global.perk_state.pandorasBox.first_combat) 
	or (perk.id = "longBow" and bow_active) {
	    a = 0.5;
	}

	if (perk.id = "sacDagger" and obj_control.player_hp != 1) a = 0.5; else a = 1;
	if (perk.id = "pray" and global.perk_state.pray.count != 4) a = 0.5; else a = 1;
}


var col = c_white;
if (obj_control.is_endgame) col = c_black;

draw_sprite_ext(spr_perk, perk.index, x + activate_x + random_range(-shake, shake), y + random_range(-shake, shake), image_xscale, image_yscale, 0, col, a);

if (perk.id == "tarotDeck" && selected) {
	draw_text_color(x+12 + activate_x, y - 4, global.perk_state.tarotDeck.max_int, obj_control.inteligence_col, obj_control.inteligence_col, obj_control.inteligence_col, obj_control.inteligence_col, 1);
}

if (perk.id == "pray" && selected) {
    // Count is indexed, so goes 0 - 4. Add one to make it human readable
    draw_text_color(x+12 + activate_x, y - 4, string(global.perk_state.pray.count + 1), obj_control.inteligence_col, obj_control.inteligence_col, obj_control.inteligence_col, obj_control.inteligence_col, 1)
}