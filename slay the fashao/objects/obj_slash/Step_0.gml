depth = -5;

if (missed and audio_is_playing(sfx_attack)) {
	audio_stop_sound(sfx_attack);
	audio_play_sound(sfx_attack_miss, 10, false, 1, 0, random_range(0.8, 1.2))
}
