if (impact_timer > 0) impact_timer--;
if (player_dead) death_amount = min(death_amount + 0.02, 0.6);
int_shake = approach(int_shake, 0, 0.5);

var en = noone;

if (instance_exists(obj_enemy)) {
	en = obj_enemy.type;
	
	switch(en) {
		case EnemyType.BABY:
			if (random(350) < 1) {
				var snd = audio_play_sound(sfx_enemy_child_rand, 2, false);
				audio_sound_pitch(snd, random_range(0.5, 1.5));
				audio_sound_gain(snd, random_range(0.5, 1.5), 0);
			}
		break;
		case EnemyType.LEECH:
			if (random(350) < 1) {
				var snd = audio_play_sound(sfx_enemy_leech_rand, 2, false);
				audio_sound_pitch(snd, random_range(0.5, 1.5));
				audio_sound_gain(snd, random_range(0.5, 1.5), 0);
			}
		break;
		case EnemyType.NIGHTMARE:
			if (random(450) < 1) {
				var snd = audio_play_sound(sfx_enemy_nightmare_rand, 2, false);
				audio_sound_pitch(snd, random_range(0.5, 1.5));
				audio_sound_gain(snd, random_range(0.5, 1.5), 0);
			}
		break;
		case EnemyType.MANTICORE:
			if (random(200) < 1) {
				var snd = audio_play_sound(sfx_enemy_manticore_rand, 2, false);
				audio_sound_pitch(snd, random_range(0.5, 1.5));
				audio_sound_gain(snd, random_range(0.5, 1.5), 0);
			}
		break;
		case EnemyType.CLOUD_MONKEY:
			if (audio_sound_get_gain(sfx_cloudmonkey) = 0) {
				audio_sound_gain(sfx_cloudmonkey, 1, 2500);
				audio_sound_gain(sfx_firelord, 0, 2500);
				audio_sound_gain(sfx_giant, 0, 2500);
				audio_sound_gain(sfx_splitscreen, 0, 2500);
				audio_sound_gain(sfx_thorns, 0, 2500);
				audio_sound_gain(sfx_fihh, 0, 2500);
			}
		break;
		case EnemyType.FIRELORD:
			if (audio_sound_get_gain(sfx_firelord) = 0) {
				audio_sound_gain(sfx_cloudmonkey, 0, 2500);
				audio_sound_gain(sfx_firelord, 1, 2500);
				audio_sound_gain(sfx_giant, 0, 2500);
				audio_sound_gain(sfx_splitscreen, 0, 2500);
				audio_sound_gain(sfx_thorns, 0, 2500);
				audio_sound_gain(sfx_fihh, 0, 2500);
			}
		break;
		case EnemyType.GIANT:
			if (audio_sound_get_gain(sfx_giant) = 0) {
				audio_sound_gain(sfx_cloudmonkey, 0, 2500);
				audio_sound_gain(sfx_firelord, 0, 2500);
				audio_sound_gain(sfx_giant, 1, 2500);
				audio_sound_gain(sfx_splitscreen, 0, 2500);
				audio_sound_gain(sfx_thorns, 0, 2500);
				audio_sound_gain(sfx_fihh, 0, 2500);
			}
		break;
		case EnemyType.SPLIT_SCREEN:
			if (audio_sound_get_gain(sfx_splitscreen) = 0) {
				audio_sound_gain(sfx_cloudmonkey, 0, 2500);
				audio_sound_gain(sfx_firelord, 0, 2500);
				audio_sound_gain(sfx_giant, 0, 2500);
				audio_sound_gain(sfx_splitscreen, 1, 2500);
				audio_sound_gain(sfx_thorns, 0, 2500);
				audio_sound_gain(sfx_fihh, 0, 2500);
			}
		break;
		case EnemyType.THORNS:
			if (audio_sound_get_gain(sfx_thorns) = 0) {
				audio_sound_gain(sfx_cloudmonkey, 0, 2500);
				audio_sound_gain(sfx_firelord, 0, 2500);
				audio_sound_gain(sfx_giant, 0, 2500);
				audio_sound_gain(sfx_splitscreen, 0, 2500);
				audio_sound_gain(sfx_thorns, 1, 2500);
				audio_sound_gain(sfx_fihh, 0, 2500);
			}
		break;
		case EnemyType.FISH:
		case EnemyType.TRIDENT:
			if (audio_sound_get_gain(sfx_fihh) = 0) {
				audio_sound_gain(sfx_cloudmonkey, 0, 2500);
				audio_sound_gain(sfx_firelord, 0, 2500);
				audio_sound_gain(sfx_giant, 0, 2500);
				audio_sound_gain(sfx_splitscreen, 0, 2500);
				audio_sound_gain(sfx_thorns, 0, 2500);
				audio_sound_gain(sfx_fihh, 1, 2500);
			}
		break;
		
		default:
			audio_sound_gain(sfx_cloudmonkey, 0, 1000);
			audio_sound_gain(sfx_firelord, 0, 1000);
			audio_sound_gain(sfx_giant, 0, 1000);
			audio_sound_gain(sfx_splitscreen, 0, 1000);
			audio_sound_gain(sfx_thorns, 0, 1000);
			audio_sound_gain(sfx_fihh, 0, 1000);
			
		break;
	}
} else {
	audio_sound_gain(sfx_cloudmonkey, 0, 1000);
	audio_sound_gain(sfx_firelord, 0, 1000);
	audio_sound_gain(sfx_giant, 0, 1000);
	audio_sound_gain(sfx_splitscreen, 0, 1000);
	audio_sound_gain(sfx_thorns, 0, 1000);
	audio_sound_gain(sfx_fihh, 0, 1000);
}

if (random(6000) < 1) {
	var snd = audio_play_sound(sfx_knocking, 4, false, random_range(0.5, 1.5));
	audio_sound_pitch(snd, random_range(0.7,1.3));
}