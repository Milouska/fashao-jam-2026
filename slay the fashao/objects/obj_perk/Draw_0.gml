var a = image_alpha;

if (global.perk_state.secondChance.used_up)
or (global.perk_state.pandorasBox.first_combat = false) {
    a = 0.5;
}

draw_sprite_ext(spr_perk, perk.index, x, y, image_xscale, image_yscale, 0, c_white, a);

if (perk.id == "tarotDeck" && selected) {
	draw_text_color(x+8, y+8, global.perk_state.tarotDeck.max_int, obj_control.inteligence_col, obj_control.inteligence_col, obj_control.inteligence_col, obj_control.inteligence_col, 1);
}

if (perk.id == "pray" && selected) {
    // Count is indexed, so goes 0 - 4. Add one to make it human readable
    draw_text_color(x+8, y+8, global.perk_state.pray.count + 1, obj_control.inteligence_col, obj_control.inteligence_col, obj_control.inteligence_col, obj_control.inteligence_col, 1)
}