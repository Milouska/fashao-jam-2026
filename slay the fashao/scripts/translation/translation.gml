global.en = {
    "event.combat.text": "Fight to the death",
    "event.walk.text": "Improve one stat by a point",
    "event.balance.increase.text": "Choose stat to increase by {0}",
    "event.balance.decrease.text": "Choose stat to decrease by 2",
    "event.fountain.text": "Max hp +1 and 3hp heal or stat +1?",
    "event.fork.text": "It appears the tube splits into two.",
    "event.over.text": "You died. Again.",
    "event.perk.text": "Choose a perk",

    "event.over.enemies": "Kills",
    "event.over.damage": "Damage given",
    "event.over.taken": "Damage taken",
    "event.over.rounds": "Rounds",
    "event.over.tokens": "Tokens sliced",
    "event.over.intelligence": "Intelligence",
    "event.over.intelligence.high": "brilliant",
    "event.over.intelligence.mid": "curious...",
    "event.over.intelligence.low": "dumbass",
    "event.over.time": "Time",
    "event.over.combo": "Token combo",
    "event.over.final_boss": "Final boss damage",

    "ui.stats": "STATS",
    "ui.strength": "Strength",
    "ui.endurance": "Endurance",
    "ui.stamina": "Stamina",
    "ui.wisdom": "Wisdom",
    "ui.intelligence": "Intelligence",
    "ui.health": "Health",
    "ui.inventory": "Inventory",
    "ui.turn": "Turn {0}",
	"ui.fatigue": "Token fatigue {0}",

    "perks.twoToTwo.name": "2 to 2 - Gain 2 max HP and heal 2 HP after every fight, but your defense tokens are capped at 2.",
    "perks.tippingTheScales.name": "Tipping the Scales - Scales add 3 instead of 2.",
    "perks.crazyFrog.name": "Crazy Frog - Randomize.",
    "perks.lastStand.name": "Last Stand - Deal double damage while at or below 3 HP.",
    "perks.bruh.name": "Bruh - Every 5 turns, the enemy deals at most 1 damage.",
    "perks.shuffleTheDeck.name": "Shuffle the Deck - Start each combat with 3 random tokens.",
    "perks.casino.name": "Casino - Every fight, your intelligence is randomized between 0 and your current max (stackable).",
    "perks.circle2.name": "Circle 2 - Circling a fireball twice spawns two fireballs.",
    "perks.lifeSteal.name": "Life Steal - Heal 1 HP after every combat.",
    "perks.viagra.name": "Viagra - Endurance has a 50% chance to give you an extra shield.",
    "perks.willYouNeedThatSword.name": "Will You Need That Sword? - Fireballs deal double damage, but attacks can miss.",
    "perks.ironMuscles.name": "Iron Muscles - Gain 1 shield for every 4 strength.",
    "perks.thornedHide.name": "Thorned Hide - Deal 1 damage for every 3 endurance.",
    "perks.adrenaline.name": "Adrenaline - Deal 2 damage at the start of each combat.",
    "perks.potionOfHealth.name": "Potion of Health - Gain 4 max HP.",
    "perks.crossroads.name": "Crossroads - All enemies deal +2 damage, but after each combat you can level up or heal.",
    "perks.secondChance.name": "Second Chance - Survive death once with 1 HP (stackable).",
    "perks.choices.name": "Choices - Chests now drop 4 perks to choose from",
    "perks.twoItems.name": "Less is More - Chests only drop two perks, but you can pick up both",
    "perks.lamp.name": "Lamplighter - Spawn a lamp, around which time passes very slowly"
}

// NOTE: Whenever new translations are added, we must extract all unique 
// characters and add them to the font settings otherwise they won't render
global.zh = {
    "event.combat.text": "战斗至死",
    "event.walk.text": "任意属性提升1点",
    "event.balance.increase.text": "选择一项属性提升{0}点",
    "event.balance.decrease.text": "选择一项属性降低2点",
    "event.fountain.text": "最大生命值+1并恢复3点生命，还是属性+1？",
    "event.fork.text": "前方的道路似乎分成了两条。",
    "event.over.text": "你死了。又一次。",
    "event.perk.text": "选择一项福利",

    "event.over.enemies": "击杀数",
    "event.over.damage": "造成伤害",
    "event.over.taken": "承受伤害",
    "event.over.rounds": "回合数",
    "event.over.tokens": "已切割代币",
    "event.over.intelligence": "智力",
    "event.over.intelligence.high": "天才",
    "event.over.intelligence.mid": "好奇……",
    "event.over.intelligence.low": "蠢货",
    "event.over.time": "时间",
    "event.over.combo": "代币组合",
    "event.over.final_boss": "最终Boss伤害",

    "ui.stats": "属性",
    "ui.strength": "力量",
    "ui.endurance": "耐力",
    "ui.stamina": "体力",
    "ui.wisdom": "智慧",
    "ui.intelligence": "智力",
    "ui.health": "生命值",
    "ui.inventory": "背包",
    "ui.turn": "第{0}回合",
	"ui.fatigue": "代币疲劳 {0}",

    "perks.twoToTwo.name": "",
    "perks.tippingTheScales.name": "",
    "perks.crazyFrog.name": "",
    "perks.lastStand.name": "",
    "perks.bruh.name": "",
    "perks.shuffleTheDeck.name": "",
    "perks.casino.name": "",
    "perks.circle2.name": "",
    "perks.lifeSteal.name": "",
    "perks.viagra.name": "",
    "perks.willYouNeedThatSword.name": "",
    "perks.ironMuscles.name": "",
    "perks.thornedHide.name": "",
    "perks.adrenaline.name": "",
    "perks.potionOfHealth.name": "",
    "perks.crossroads.name": "",
    "perks.secondChance.name": "",
    "perks.choices.name": "",
    "perks.twoItems.name": "",
    "perks.lamp.name": ""
}

global.BABYMODE = false

global.t = function(key) {
    if (!struct_exists(global.en, key)) {
        throw (string("Translation key {0} does not exist", key));
    }
    return struct_get(global.BABYMODE ? global.en : global.zh, key)
}