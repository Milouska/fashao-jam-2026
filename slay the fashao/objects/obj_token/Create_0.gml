friction = 0.1;
max_speed = 5;
type = TokenType.ENDUREANCE
value = 1
selected = false;
selected_once = false;
select_cd = 20;
image_speed = 0;
depth = -2;

spin = random_range(-4, 4);

bubble_xscale = 1;
bubble_yscale = 1;
bubble_a = random_range(0,pi);
bubble_alpha = 0.9;

//wisdom token select calculation
wisdom_prev_dir = 0;
wisdom_dir_total = 0;

//wisdom jump when no int
token_jump_y = 0;
token_jump_a = 0;

//trident interaction
deactivated = false;

//bubble melody note
note = -1; //1,2,3

//target perk interaction
target = false;
target_scale = 0;
target_alpha = 0;

//lamp
light_radius = 0;
lamp_start = 30;

function play_sound() {
    audio_play_sound(
        choose(sfx_token_1, sfx_token_2, sfx_token_3, sfx_token_4, sfx_token_5),
        1,
        false,
        random_range(0.6, 1),
        undefined,
        random_range(1, 2)
    )
}

function play_token_hit() {
    audio_play_sound(sfx_token_hit, 1, false, 1, 0, obj_control.token_select_pitch)
    obj_control.token_select_pitch += 0.15
}

play_sound()