var thickness = 4;

if (type > 4) thickness = 6;
if (type = TokenType.NOTE1_TOKEN or type = TokenType.NOTE2_TOKEN or type = TokenType.NOTE3_TOKEN) thickness = 5;

var bcol = make_color_rgb(100,100,100);

var tcol = c_white;
if (deactivated) and (random(160) < 159) {
	tcol = make_color_rgb(150,150,150);
	bcol = make_color_rgb(80,80,80);
}

for (var i = 1; i < thickness; i++) {
	draw_sprite_ext(spr_token, type, x, y + i - token_jump_y, image_xscale, image_yscale, image_angle + sin((token_jump_y/16) * pi * 2) * 10, bcol, 1);
}

draw_sprite_ext(spr_token, type, x, y - token_jump_y, image_xscale, image_yscale, image_angle + sin((token_jump_y/16) * pi * 2) * 10, tcol, 1);

if (type = TokenType.WISDOM) and (!deactivated) {
	var dir = point_direction(x,y,mouse_x,mouse_y);
	var len = 24;
	draw_sprite_ext(spr_line_end, 0, x + lengthdir_x(len,dir), y + lengthdir_y(len,dir), 1, 1, 0, obj_control.wisdom_col, 1);
	
	var step = 6;
	for (var i = 0; i < abs(wisdom_dir_total) / step; i++) {
		draw_sprite_ext(spr_line_end, 0, x + lengthdir_x(len,dir + wisdom_dir_total - i * step * sign(wisdom_dir_total)), y + lengthdir_y(len,dir + wisdom_dir_total - i * step * sign(wisdom_dir_total)) - token_jump_y, 1, 1, 0, obj_control.wisdom_col, 1);
	}
}

if (type = TokenType.BUBBLE_TOKEN) {
	draw_sprite_ext(spr_bubble, 0, x, y, 0.2 * bubble_xscale, 0.2 * bubble_yscale, image_angle, c_white, bubble_alpha);
}

if (type = TokenType.LAMP_PERK) {
	lamp_start = approach(lamp_start, 0, 1);
	if (lamp_start = 0) {
		light_radius = lerp(light_radius, 96, 0.2);
	}
	draw_sprite_ext(spr_light, 0, x, y, 1 / 320 * light_radius * 2, 1 / 320 * light_radius * 2, random(360), make_colour_rgb(223, 113, 38), 0.5);
	draw_set_alpha(0.3);
	draw_circle_colour(x, y, light_radius, make_colour_rgb(223, 113, 38), make_colour_rgb(223, 113, 38), true);
	draw_set_alpha(1);
}

draw_sprite_ext(spr_perk, 32, x, y, target_scale, target_scale, target_alpha * 90, c_white, target_alpha);


//draw_text(x,y+ 24, type);