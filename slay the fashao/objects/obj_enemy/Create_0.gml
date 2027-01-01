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
	LUTE,
	THRONE,
    BORDERLESS,
}

death_callback = undefined

enum EnemyState {
	APPEAR,
	IDLE,
	ATTACK,
	DEATH
}

// Player damage
dmg_strength  = 1
dmg_fireball = 4

is_final_bossfight = false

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

// Collection of enemy damage per turn. Damage is displayed by an amount of icons corresponding to the dmg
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
if (obj_control.queue_bossfight && obj_control.game_rounds >= 65 && obj_control.game_rounds < 100) {
    type = EnemyType.LUTE;
    enemy_attacks = [2, 3, 3]
    enemy_hp = 20
    obj_control.queue_bossfight = false
}

// FOURTH BOSSFIGHT - queued + after round 99
if (obj_control.queue_bossfight && obj_control.game_rounds >= 120 && obj_control.game_rounds < 200) {
    type = EnemyType.BABY;
    enemy_attacks = [0, 0, 0, 10, 0]
    enemy_hp = 60
    obj_control.queue_bossfight = false
}

// FIFTH BOSSFIHGT - queued + after round 200
// The idea is that player is not meant to beat this
if (obj_control.queue_bossfight && obj_control.game_rounds >= 200 && !obj_control.is_endgame) {
    type = EnemyType.THRONE;
    enemy_attacks = []
    for (var i = 0; i <= 40; i++) {
        array_push(enemy_attacks, i)
    }
    enemy_hp = 262
    obj_control.queue_bossfight = false
    is_final_bossfight = true
}

//bubble barrier for lute guy
bubble_barrier = false;
bubble_ang = random(360);
bubble_shake = 0;
bubble_scale = 0;
bubble_alpha = 0;
bubble_a = 0;
bubble_xscale = 0;
bubble_yscale = 0;
bubble_melody = [];
bubble_failed = false;

// ENDGAME CODE!!!!!!!!!!!!!!!!!!!!!!!
// Anything beyond this until its stopped is meant to randomize the game
if (obj_control.is_endgame) {
    enemy_hp = irandom_range(0, 180)
    var ran_turns = irandom_range(0, 50)
        
    // Lute stays normal, we dont have more notes & sprites. 
    // But amount of turns and HP varies
    if (type != EnemyType.LUTE) {
        enemy_attacks = []
    
        repeat(ran_turns) {
            array_push(enemy_attacks, irandom_range(0, 60))
        }  
    }

    if (type == EnemyType.TRIDENT) {
        tridents_spawn = irandom_range(5, 30)
    }
}
// ENGAME CODE END
///////////////////

if (is_perk_active("crossroads")) {
    enemy_hp = round(enemy_hp * 1.25)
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

// LEECH steals tokens from a player, but returns them when he dies
player_strength = obj_control.strength
player_endurance = obj_control.endurance
player_stamina = obj_control.stamina
player_wisdom = obj_control.wisdom
player_inteligence = obj_control.inteligence

if (type == EnemyType.BORDERLESS) {
    with(obj_barier) {
        instance_destroy()
    }
}


function take_damage(amount, shake = 32) {
    enemy_hp -= amount
    enemy_shake = shake

    obj_control.stats.damage_given += amount

    if (is_final_bossfight) {
        obj_control.stats.damage_final_boss += amount
    }
}