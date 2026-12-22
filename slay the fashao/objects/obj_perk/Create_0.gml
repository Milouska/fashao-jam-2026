enum PerkType {
	TWO_TWO,
	TIPPING_SCALES,
	CRAZY_FROG,
	HALO,
	VAMPIRISM,
	DOUBLE_CIRCLE,
	WIZARD_HAT,
	HEAL_POTION,
	ENLIGHTENMENT,
	BACKSTAB,
	SHIELD_BASH,
	SWORD_DEFLECT
}

image_alpha = 0;

target_x = 0;
target_y = 0;

type = irandom(array_length(global.perk_list) - 1);