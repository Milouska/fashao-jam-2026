image_xscale = lerp(image_xscale, 1, 0.2);
image_yscale = lerp(image_yscale, 1, 0.2);

image_angle += spin * speed;


if (selected) and (!deactivated) {
	if (type < 5) {
		repeat(value) {
			var token_flash = instance_create_depth(x,y,-100,obj_token_select);
			token_flash.image_index = type;
			token_flash.image_speed = 0;
			token_flash.sprite_index = sprite_index;
			token_flash.image_angle = image_angle;
			token_flash.parent = id;
		}
	}
    
	if (selected_once = false) {
		var token_flash = instance_create_depth(x,y,-100,obj_token_quickflash);
		token_flash.image_index = type;
		token_flash.image_speed = 0;
		token_flash.sprite_index = sprite_index;
		token_flash.image_angle = image_angle;
		token_flash.parent = id;
		selected_once = true;
        //play_token_hit()
	}
}
if (type < 5) and (!deactivated) {
	repeat(value) {
		var token_flash = instance_create_depth(x,y,-100,obj_token_select);
		token_flash.image_index = type;
		token_flash.image_speed = 0;
		token_flash.sprite_index = sprite_index;
		token_flash.image_angle = image_angle;
		token_flash.image_alpha = 0.02;
		token_flash.parent = id;
	}
}

var token_width = 16;
if (type > 4) token_width = 24;
if (instance_exists(obj_barier) && point_distance(x,y,room_width/2,room_height/2) > obj_barier.radius - token_width) {
	direction = direction - 180 - angle_difference(direction-180,point_direction(x,y,room_width/2,room_height/2));
	motion_add(point_direction(x,y,room_width/2,room_height/2), friction * 2);
    play_sound()
}

if (type = TokenType.BUBBLE_TOKEN) {
	if (selected = false) {
		bubble_a += 0.1;
		bubble_xscale = 1 - sin(bubble_a) * 0.1;
		bubble_yscale = 1 - cos(bubble_a) * 0.1;
	} else {
		bubble_xscale = lerp(bubble_xscale, 0, 0.2);
		bubble_yscale = lerp(bubble_yscale, 0, 0.2);
		bubble_alpha = approach(bubble_alpha, 0, 0.1);
		if (bubble_alpha = 0) {
			instance_destroy();
		}
	}
}

token_jump_a = approach(token_jump_a, 0, 0.3);
token_jump_y = abs(sin(token_jump_a)) * 16;

if (target) {
	target_scale = approach(target_scale, 1, 0.05);
	target_alpha = approach(target_alpha, 0.8, 0.08);
} else {
	target_scale = approach(target_scale, 2, 0.05);
	target_alpha = approach(target_alpha, 0, 0.08);
}