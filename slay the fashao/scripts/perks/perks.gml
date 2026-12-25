// ORDER MUST MATCH THE ORDER OF SPRITES IN spr_perk
global.perk_list = [
    "twoToTwo", // ✅
    "tippingTheScales", // ✅
    "crazyToad", // ✅
    "sacDagger", // ✅
    "pray", // ✅
    "pandorasBox", // ✅
    "tarotDeck", // ✅
    "twoRings", // ✅
    "vampirism", // ✅
    "supplements", // ✅
    "wizardHat", // ✅
    "ironMuscles", // ✅
    "shieldBash", // ✅
    "longBow", // ✅
    "potionOfHealth", // ✅
    "crossroads",
    "secondChance", // ✅
    "looting", // ✅
    "twoItems",
    "lamp" // ✅
]

global.active_perks = []
global.hovered_perk = undefined

// if perk needs a state, place it here
function default_perk_state() {
    return {
        "secondChance": { used_up: false },
    	"pandorasBox": { first_combat: true },
    	"tarotDeck": { max_int: 0 },
        "pray": { count: 0 }
    }
}

global.perk_state = default_perk_state()

function add_perk(perk_id) {
    if (array_get_index(global.active_perks, perk_id) > -1) {
        log("PERK IS ALREADY IN USE")
        return
    }
    
    array_push(global.active_perks, perk_id)
    
    // One time code for when perk becomes active
    switch(perk_id) {
        case "twoToTwo":
            obj_control.player_max_hp += 2
            obj_control.endurance = min(2, obj_control.endurance)
            break
        
        case "potionOfHealth":
            obj_control.player_max_hp += 4
            obj_control.heal(4)
            break;
    }
}

function is_perk_active(perk_id) {
    return array_get_index(global.active_perks, perk_id) > -1
}

function get_random_perk() {
    var available = array_filter(global.perk_list, function(perk_id) {
        return !array_contains(global.active_perks, perk_id)
    })
    
    var perk_id = array_choose(available)
    var index = array_get_index(global.perk_list, perk_id)
    
    return {
        id: perk_id,
        index,
    }
}