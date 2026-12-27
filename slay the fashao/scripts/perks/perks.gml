// ORDER MUST MATCH THE ORDER OF SPRITES IN spr_perk
function default_perk_list() {
    return [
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
        "crossroads", // ✅
        "secondChance", // ✅
        "looting", // ✅
        "twoItems", // ✅
        "lamp", // ✅
        "odurawaz",
        "imbalance"
    ]
}

global.perk_list = default_perk_list()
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
    array_delete(global.perk_list, array_get_index(global.perk_list, perk_id), 1)
    
    // One time code for when perk becomes active
    switch(perk_id) {
        case "twoToTwo":
            obj_control.player_max_hp += 2
            obj_control.endurance = min(2, obj_control.endurance)
            break
        
        case "potionOfHealth":
            obj_control.player_max_hp += 4
            obj_control.heal(4)
            break

        case "imbalance":
            var token_pool = array_shuffle([
                TokenType.STRENGTH,
                TokenType.ENDUREANCE,
                TokenType.STAMINA,
                TokenType.WISDOM,
                TokenType.INTELIGENCE
            ])


            break
    }
}

function is_perk_active(perk_id) {
    return array_get_index(global.active_perks, perk_id) > -1
}

function get_random_perk() {
    // Collect all existing already spawned perk ids making sure we don't spanw duplicates
    var existing_perk_ids = []
    with(obj_perk) {
        if (instance_count > 1 && struct_exists(self, "perk")) {
            array_push(existing_perk_ids, perk.id)
        }
    }

    var available = array_filter(global.perk_list, method({ existing_perk_ids }, function(perk_id) {
        return !array_contains(global.active_perks, perk_id) && !array_contains(existing_perk_ids, perk_id)
    }))

    if (array_length(available) == 0) {
        return undefined
    }
    
    var perk_id = array_choose(available)
    var index = array_get_index(default_perk_list(), perk_id)
    
    return {
        id: perk_id,
        index,
    }
}

function show_activated_perk(perk_id) {
    if (is_undefined(perk_id) || !array_contains(global.active_perks, perk_id)) {
        log("Attempted to activate invalid perk")
    }

    with(obj_perk) {
        if (perk_id == perk.id) {
            activated = true;
        }
    }

    // TODO: play a sound when perk activates
}