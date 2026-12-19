image_angle = random(360);

image_speed = 1;

audio_play_sound(
    choose(sfx_attack_1, sfx_attack_2, sfx_attack_3, sfx_attack_4),
    1, 
    false,
    0.15,
    0,
    random_range(0.75, 1.25)
)