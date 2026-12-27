image_alpha = 0;

target_x = 0;
target_y = 0;

perk = get_random_perk()

is_hovered = false
selected = false;
released = false;
activated = false

max_perk_pick = 1;
if (is_perk_active("twoItems")) max_perk_pick = 2;


//activate animation
activate_x = 0;
activate_cd = 0;
activate_cd_max = 20;