image_alpha = approach(image_alpha, 1, 0.06);

x = lerp(x, target_x, 0.1);
y = lerp(y, target_y, 0.1);

var start_x = x - sprite_width / 2;
var start_y = y - sprite_height / 2;
var inside = point_in_rectangle(mouse_x, mouse_y, start_x, start_y, start_x + sprite_width, start_y + sprite_height);

if (inside && !is_hovered && is_undefined(global.hovered_perk)) {
	is_hovered = true;
	global.hovered_perk = perk.id
} else if (!inside && is_hovered) {
	is_hovered = false;
	global.hovered_perk = undefined;
}

if (is_hovered) {
	var token_flash = instance_create_depth(x,y,-100,obj_token_select);
	token_flash.image_index = perk.index;
	token_flash.image_speed = 0;
	token_flash.sprite_index = spr_perk;
	token_flash.image_angle = image_angle;
	token_flash.image_alpha = 0.03;
	token_flash.scale = image_xscale;
	//token_flash.parent = id;
}

if (mouse_check_button_released(mb_left)) released = true;

if (selected) {
	image_xscale = lerp(image_xscale, 0.5, 0.1);
	image_yscale = lerp(image_yscale, 0.5, 0.1);
} else {
	repeat(3) {
		var shiny = instance_create_depth(x, y, 1, obj_shiny);
		shiny.target = id;
	}
	
	if (inside and released and mouse_check_button(mb_left)) {
		with(obj_perk) max_perk_pick = approach(max_perk_pick, 0, 1);
		
		selected = true;
		add_perk(perk.id);
		if (perk.id = "tarotDeck") {
			global.perk_state.tarotDeck.max_int = obj_control.inteligence;
		}
		audio_play_sound(sfx_perk_slice, 10, false);
		target_x = 640 - 48 - 48 * floor((array_length(global.active_perks) - 1) / 9);
		target_y = 72 + (array_length(global.active_perks) - 1) * 32 - 32*9*floor((array_length(global.active_perks) - 1) / 9);
		
		if (max_perk_pick = 0) {
			with(obj_perk) {
				if (selected = false) instance_destroy();
			}
			with(obj_chest) state = 1;
		
			call_later(20, time_source_units_frames, method(self, function() {
		        with(obj_control) {
					collided_tokens = [];
					end_player_turn();
					start_random_event();
				}
		    }))
		}
	}
}

//activated animation
if (activated) {
	activated = false;
	audio_play_sound(sfx_perk_activated, 10, false, 1, 0, 1 + 0.05 * array_get_index(global.active_perks, perk.id));
	
	activate_x = -16;
	activate_cd = activate_cd_max;
}

activate_cd = approach(activate_cd, 0, 1);
if (activate_cd = 0) {
	activate_x = lerp(activate_x, 0, 0.2);
}