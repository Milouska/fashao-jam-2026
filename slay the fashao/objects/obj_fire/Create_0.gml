image_yscale = random_range(0.6, 1.3);
image_xscale = random_range(0.8, 1.2) * choose(-1, 1);
life = random_range(60,120);
image_speed = random_range(0.4,0.6);

direction = random(360);
speed = random_range(6,14);
vspeed *= 0.7;
friction = 0.5;

if (!audio_is_playing(sfx_fire)) {
    audio_play_sound(sfx_fire, 1, true)
}