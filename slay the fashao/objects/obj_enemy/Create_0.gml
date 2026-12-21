 //enemies
enum EnemyType {
	BABY,
	GIANT,
	MANTICORE,
	NIGHTMARE,
	FIRELORD,
	CLOUD_MONKEY,
	SPLIT_SCREEN,
	THORNS,
	LEECH,
	FISH,
	TRIDENT,
} 

death_callback = undefined

enum EnemyState {
	APPEAR,
	IDLE,
	ATTACK,
	DEATH
}

// Collection of enemy damage per turn. Damage is displayed by an amount of icons corresponding to the dmg
enemy_turn_index = 0

enemy_state = EnemyState.APPEAR;
type = array_choose(global.enemy_pool)

if (obj_control.queue_bossfight) {
    audio_play_sound(sfx_start_bossfight, 1, false)
} else {
    audio_play_sound(sfx_start_fight, 1, false)
}

// Always fight this tall ass head baby in first combat
if (obj_control.stats.enemies_killed == 0) {
    type = EnemyType.BABY;
}

// FIRST BOSSFIGHT - queued + before round 60
if (obj_control.queue_bossfight && obj_control.game_rounds < 50) {
    type = EnemyType.SPLIT_SCREEN;
    obj_control.queue_bossfight = false
}

var attacks_data = global.enemy_attacks[type]

enemy_attacks = attacks_data.attacks
enemy_hp = attacks_data.hp
leech = struct_get(attacks_data, "leech") ?? 0
tokens_spawn = struct_get(attacks_data, "tokens") ?? 0
clouds = struct_get(attacks_data, "clouds") ?? 0
bubbles_spawn = struct_get(attacks_data, "bubbles") ?? 0
tridents_spawn = struct_get(attacks_data, "tridents") ?? 0
thorned = false;

// SECOND BOSSFIGHT - queued + after round 60
if (obj_control.queue_bossfight && obj_control.game_rounds >= 50 && obj_control.game_rounds < 60) {
    type = EnemyType.TRIDENT;
    enemy_attacks = [3, 3, 0]
    enemy_hp = 18
	tridents_spawn = 6
    obj_control.queue_bossfight = false
}

// THIRD BOSSFIGHT - queued + after round 60
if (obj_control.queue_bossfight && obj_control.game_rounds >= 60 && obj_control.game_rounds < 100) {
    type = EnemyType.GIANT;
    enemy_attacks = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]
    enemy_hp = 40
    obj_control.queue_bossfight = false
}

// FORTH BOSSFIGHT - queued + after round 99
if (obj_control.queue_bossfight && obj_control.game_rounds >= 100 && obj_control.game_rounds < 200) {
    type = EnemyType.BABY;
    enemy_attacks = [0, 0, 0, 12, 0]
    enemy_hp = 60
    obj_control.queue_bossfight = false
}

// FIFTH BOSSFIHGT - queued + after round 200
// The idea is that player is not meant to beat this
if (obj_control.queue_bossfight && obj_control.game_rounds >= 200) {
    type = EnemyType.GIANT;
    enemy_attacks = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20]
    enemy_hp = 300
    obj_control.queue_bossfight = false
}

max_enemy_hp = enemy_hp;

turn_count = 0; //which attack from enemy_attacks array to use this turn
attacked = false; //if already attacked this is set to true
intention_alpha = 0; //show intention of next attack

// attack effect
attack_a = pi/2;
enemy_scale = 0.5;
enemy_rot = 0;
enemy_a = pi / 4;
enemy_attack_a = - pi / 4 * 3;

// hit effect
enemy_shake = 0;
shake_x = 0;
shake_y = 0;

// enemy appear effect
enemy_alpha = 0;

// getting attacked
pending_slash = 0;
pending_fireball = 0;

// Shape
shape_size = 0