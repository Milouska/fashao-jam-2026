draw_set_font(font_zh)
font_add_enable_aa(false)

var t_x = 88
var t_y = 80

//turn text black when in endgame
var t_col = c_white;
if (is_endgame) t_col = c_black;

if (game_state == GameState.OVER) {
    var over_text = global.t("event.over.text")

    draw_set_halign(fa_center);
    draw_text(room_width / 2, y + 32, over_text)
    
    draw_set_halign(fa_right);
    draw_text_colour(room_width / 2 - 120, t_y + 20, global.t("event.over.enemies"), c_gray, c_gray, c_gray, c_gray, 1)
    draw_text_colour(room_width / 2 - 120, t_y + 40, global.t("event.over.tokens"), c_gray, c_gray, c_gray, c_gray, 1)
    draw_text_colour(room_width / 2 - 120, t_y + 60, global.t("event.over.combo"), c_gray, c_gray, c_gray, c_gray, 1)
    draw_text_colour(room_width / 2 - 120, t_y + 80, global.t("event.over.rounds"), c_gray, c_gray, c_gray, c_gray, 1)
    draw_text_colour(room_width / 2 - 120, t_y + 100, global.t("event.over.damage"), c_gray, c_gray, c_gray, c_gray, 1)
    draw_text_colour(room_width / 2 - 120, t_y + 120, global.t("event.over.taken"), c_gray, c_gray, c_gray, c_gray, 1)
	draw_text_colour(room_width / 2 - 120, t_y + 140, global.t("event.over.time"), c_gray, c_gray, c_gray, c_gray, 1)
    draw_text_colour(room_width / 2 - 120, t_y + 160, global.t("event.over.final_boss"), c_gray, c_gray, c_gray, c_gray, 1)

    if (stats.enemies_killed_heaven > 0) {
        draw_text_colour(room_width / 2 - 120, t_y + 180, global.t("event.over.heaven"), c_gray, c_gray, c_gray, c_gray, 1)
    }
    
    draw_set_halign(fa_left);
    draw_text_colour(room_width / 2 + 150, t_y + 20, stats.enemies_killed, t_col, t_col, t_col, t_col, 1)
    draw_text_colour(room_width / 2 + 150, t_y + 40, stats.tokens_sliced, t_col, t_col, t_col, t_col, 1)
    draw_text_colour(room_width / 2 + 150, t_y + 60, stats.tokens_max_combo, t_col, t_col, t_col, t_col, 1)
    draw_text_colour(room_width / 2 + 150, t_y + 80, game_rounds - 1, t_col, t_col, t_col, t_col, 1)
    draw_text_colour(room_width / 2 + 150, t_y + 100, stats.damage_given, t_col, t_col, t_col, t_col, 1)
    draw_text_colour(room_width / 2 + 150, t_y + 120, stats.damage_taken, t_col, t_col, t_col, t_col, 1)
    draw_text_colour(room_width / 2 + 150, t_y + 140, game_duration, t_col, t_col, t_col, t_col, 1) 
    draw_text_colour(room_width / 2 + 150, t_y + 160, stats.damage_final_boss, t_col, t_col, t_col, t_col, 1)

    if (stats.enemies_killed_heaven > 0) {
        draw_text_colour(room_width / 2 + 150, t_y + 180, stats.enemies_killed_heaven, t_col, t_col, t_col, t_col, 1)
    }
    
    draw_set_halign(fa_center);

    var perk_width = 24
    var perk_gap = 5
    var start_x = room_width / 2 - perk_width * 2.5

    for (var i = 0; i < array_length(token_pool); i++) {
        var pool_x = start_x + (perk_width + perk_gap) * i
        var name = get_token_name(token_pool[i])

        draw_sprite_ext(
            spr_token,
            token_pool[i],
            pool_x,
            t_y + 220,
            0.5,
            0.5,
            0, 
            c_white,
            1
        )
        
        var color = struct_get(obj_control, string("{0}_col", name))

        draw_text_color(
            pool_x,
            t_y + 240,
            struct_get(obj_control, name),
            color,
            color,
            color,
            color,
            1
        )
    }

    return
}

t_x = 88
t_y = 24

var g_col = make_color_rgb(120,120,120);

// Turn
var turn_text = string(global.t("ui.turn"), game_rounds)
draw_text_colour(room_width - string_width(turn_text) - 24, t_y, turn_text, t_col, t_col, t_col, t_col, 1);

//STATS
draw_text_color(t_x - 48, t_y, global.t("ui.stats"), t_col, t_col, t_col, t_col, 1);

// Draw text at the bottom of the screen saying what is happening
var desc = ""

if (game_state == GameState.BALANCE) {
    desc = balance_turn == 1 ? string(global.t("event.balance.increase.text"), is_perk_active("tippingTheScales") ? 3 : 2) : global.t("event.balance.decrease.text")
} else if (game_state == GameState.FOUNTAIN) {
    desc = is_perk_active("rest") 
        ? global.t("event.fountainRest.text")
        : global.t("event.fountain.text") 
} else {
    desc = get_event_description(game_state)    
}

// Hovering token overrides all desc texts
if (!is_undefined(global.hovered_perk)) {
    desc = global.t(string("perks.{0}.name", global.hovered_perk))
}

draw_set_valign(fa_bottom);
draw_set_halign(fa_center);

var _max_w = room_width - x - 16;
var desc_width = string_width(desc)
draw_text_ext_colour(room_width / 2, room_height - 4, desc, -1, _max_w, g_col, g_col, g_col, g_col, 1);

draw_set_valign(fa_top);
draw_set_halign(fa_right);

draw_text_color(t_x + 16 + (global.BABYMODE ? 0 : 9), t_y + 20, string(strength) + (global.BABYMODE ? " : STR" : (" : " + global.t("ui.strength"))),strength_col,strength_col,strength_col,strength_col,1);
draw_text_color(t_x + 16 + (global.BABYMODE ? 0 : 9), t_y + 40, string(endurance) + (global.BABYMODE ? " : END" : (" : " + global.t("ui.endurance"))),endurance_col,endurance_col,endurance_col,endurance_col,1);
draw_text_color(t_x + 16 + (global.BABYMODE ? 0 : 9), t_y + 60, string(stamina) + (global.BABYMODE ? " : CON" : (" : " + global.t("ui.stamina"))),stamina_col,stamina_col,stamina_col,stamina_col,1);
draw_text_color(t_x + 16 + (global.BABYMODE ? 0 : 9), t_y + 80, string(wisdom) + (global.BABYMODE ? " : WIS" : (" : " + global.t("ui.wisdom"))),wisdom_col,wisdom_col,wisdom_col,wisdom_col,1);
var int_col = inteligence_col;
if (int_shake > 0) and (random(2) < 1) int_col = c_red;
var int_sh = random_range(-int_shake, int_shake);
draw_text_color(t_x + 16 + (global.BABYMODE ? 0 : 9) + int_sh, t_y + 100, string(inteligence) + (global.BABYMODE ? " : INT" : (" : " + global.t("ui.intelligence"))),int_col,int_col,int_col,int_col,1);

draw_set_halign(fa_left);

// Only draw 2nd half in ENGLISH
if (global.BABYMODE) {
    draw_text_color(t_x + 20, t_y + 20, "ength", g_col, g_col, g_col, g_col, 1);
    draw_text_color(t_x + 20, t_y + 40, "urance", g_col, g_col, g_col, g_col, 1);
    draw_text_color(t_x + 20, t_y + 60, "centration", g_col, g_col, g_col, g_col, 1);
    draw_text_color(t_x + 20, t_y + 80, "dom", g_col, g_col, g_col, g_col, 1);
    draw_text_color(t_x + 20 + int_sh, t_y + 100, "elligence", g_col, g_col, g_col, g_col, 1);
}

//HP
var t_hp_y = 100 + 48;
var hp_text = "";
var current_hp = 0;

repeat(player_hp) {
	hp_text += "*";
	current_hp ++;
	if (current_hp >= 8) {
		hp_text += "\n";
		current_hp = 0;
	}
}

var max_hp_text = ""
var current_max_hp = 00
repeat(player_max_hp) {
	max_hp_text += "*";
	current_max_hp ++;
	if (current_max_hp >= 8) {
		max_hp_text += "\n";
		current_max_hp = 0;
	}
}

//draw bubbles on hp
var bub = false;
with(obj_token) {
	if (type = TokenType.BUBBLE_TOKEN) bub ++;
}

bub = clamp(bub, 0, player_hp);

repeat(bub) {
	draw_sprite_ext(spr_bubble, 0, 44 + (player_hp-bub)%8 * 11 + random_range(-1, 1), room_height / 2 - 10 + floor((player_hp-bub)/8) * 20 + random_range(-1, 1), 0.1, 0.1, 0, c_white, 0.8);
	bub --;
}

draw_text_color(t_x - 48, t_hp_y, global.t("ui.health") + ":\n" + max_hp_text,c_dkgray,c_dkgray,c_dkgray,c_dkgray,1);
draw_text_color(t_x - 48, t_hp_y, global.t("ui.health") + ":\n" + hp_text,strength_col,strength_col,strength_col,strength_col,1);

//STAMINA
var cam = view_camera[0];
var cam_w = camera_get_view_width(cam);
var cam_h = camera_get_view_height(cam);
var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);
//draw_sprite_ext(spr_stamina, 0, cam_x + cam_w, cam_y, 1, cam_h, 0, strength_col, 0.5);
//draw_sprite_ext(spr_stamina, 0, cam_x + cam_w, cam_y, 1, cam_h * stamina_cd / (stamina * stamina_inc), 0, stamina_col, 0.5);
if (is_perk_active("lamp") and (warm)) s_col = make_colour_rgb(223, 113, 38);
draw_sprite_ext(spr_stamina, 1, cam_x + cam_w / 2, cam_y + stamina_y, cam_w / 2 * stamina_cd / stamina_cd_max, 1, 0, t_col, 0.5);




