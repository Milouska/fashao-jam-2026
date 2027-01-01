global.enemy_attacks = [
  // Baby
  {
    attacks: [1, 1],
    hp: 6,
  },
  // Giant
  {
    attacks: [0, 1, 2, 3],
    hp: 12,
  },
  // Manticore
  {
    attacks: [2, 0],
    hp: 8,
  },
  // Nightmare
  {
    attacks: [0, 0, 4],
    hp: 15,
    tokens: 4,
  },
  // Firelord
  {
    attacks: [2, 1],
    hp: 11,
  },
  // Cloud monkey
  {
    attacks: [2, 1, 2, 0],
    hp: 8,
    clouds: 9,
  },
  // Split screen
  {
    attacks: [4, 3, 0],
    hp: 12,
  },
  // Thorns
  {
    attacks: [4, 0],
    hp: 12,
  },
  // Leech
  {
    attacks: [3, 3],
    hp: 8,
	leech: 1, //how many stats does leech take
  },
  // Fish
  {
    attacks: [3, 0],
    hp: 8,
	bubbles: 2, //how many bubbles does fish spawn
  },
  // Trident
  {
	attacks: [3, 3, 0],
    hp: 15,
	tridents: 6, //how many tridents to throw
  },
  // Lute
  {
	attacks: [2, 3],
    hp: 12,
  },
  // Throne
  {
	attacks: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20],
    hp: 10, //300
  },
  // BOrderless
  {
    attacks: [1, 3, 1, 3, 1, 0],
    hp: 8,
  }
]

// Base enemy pool
global.enemy_pool = [
    EnemyType.BABY,
	EnemyType.MANTICORE,
    EnemyType.GIANT,
]

global.perk_list = default_perk_list()
global.active_perks = []
global.hovered_perk = undefined
global.perk_state = default_perk_state()

global.selected_hand = undefined

get_random_weighted_event.bag = []