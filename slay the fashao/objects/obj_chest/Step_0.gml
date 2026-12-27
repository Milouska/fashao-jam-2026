switch (state) {
	case 0:
		len_target = 80;
		image_alpha = lerp(image_alpha, 0.6, 0.2);
		image_xscale = lerp(image_xscale, 1 * scale, 0.2);
		image_yscale = lerp(image_yscale, 1 * scale, 0.2);
	break;
	case 1:
		len_target = 200;
		image_alpha = lerp(image_alpha, 0, 0.2);
		image_xscale = lerp(image_xscale, 2 * scale, 0.2);
		image_yscale = lerp(image_yscale, 2 * scale, 0.2);
		if (image_alpha < 0.01) instance_destroy();
	break;
}

x = room_width / 2 + lengthdir_x(len, dir);
y = room_height / 2 + lengthdir_y(len, dir);
len = lerp(len, len_target, 0.2);

depth = 50;

if (opened) {
	image_index = 1;

	if (droped = false) {
		droped = true;
        
        var item_count = 3
        
        if (is_perk_active("twoItems")) {
            item_count = 2
						show_activated_perk("twoItems")
        }
        
        // Overrides `twoItems` perk
        if (is_perk_active("looting")) {
            item_count += 1
						show_activated_perk("looting")
        }

		// Overrides any perks: if we have less available tokens than item_count, we must reduce the count
		var remaining = array_length(global.perk_list)
		if (remaining < item_count) {
			item_count = remaining
		}
        
        // Space out evenly no matter the count
		var spacing = 96;
        var start_x = x - (item_count - 1) * spacing / 2;
        
        for (var i = 0; i < item_count; i++) {
            var perk = instance_create_depth(x, y - 24, 0, obj_perk);
            perk.target_x = start_x + i * spacing;
            perk.target_y = y - 128;
        }
		
		repeat(150) {
			instance_create_depth(x, y-12, -1, obj_dust);
		}
	}
}