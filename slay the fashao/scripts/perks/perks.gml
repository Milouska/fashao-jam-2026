// Perks have the same order as their sprites!!!
global.perk_list = [
    { "id": "twoToTwo", "name": "perks.twoToTwo.name", "description": "perks.twoToTwo.description" },
    { "id": "tippingTheScales", "name": "perks.tippingTheScales.name", "description": "perks.tippingTheScales.description" },
    { "id": "crazyFrog", "name": "perks.crazyFrog.name", "description": "perks.crazyFrog.description" },
    { "id": "lastStand", "name": "perks.lastStand.name", "description": "perks.lastStand.description" },
    { "id": "bruh", "name": "perks.bruh.name", "description": "perks.bruh.description" },
    { "id": "shuffleTheDeck", "name": "perks.shuffleTheDeck.name", "description": "perks.shuffleTheDeck.description" },
    { "id": "casino", "name": "perks.casino.name", "description": "perks.casino.description" },
    { "id": "circle2", "name": "perks.circle2.name", "description": "perks.circle2.description" },
    { "id": "lifeSteal", "name": "perks.lifeSteal.name", "description": "perks.lifeSteal.description" },
    { "id": "viagra", "name": "perks.viagra.name", "description": "perks.viagra.description" },
    { "id": "willYouNeedThatSword", "name": "perks.willYouNeedThatSword.name", "description": "perks.willYouNeedThatSword.description" },
    { "id": "ironMuscles", "name": "perks.ironMuscles.name", "description": "perks.ironMuscles.description" },
    { "id": "thornedHide", "name": "perks.thornedHide.name", "description": "perks.thornedHide.description" },
    { "id": "adrenaline", "name": "perks.adrenaline.name", "description": "perks.adrenaline.description" },
    { "id": "potionOfHealth", "name": "perks.potionOfHealth.name", "description": "perks.potionOfHealth.description" },
    { "id": "crossroads", "name": "perks.crossroads.name", "description": "perks.crossroads.description" },
    { "id": "secondChance", "name": "perks.secondChance.name", "description": "perks.secondChance.description" },
    { "id": "choices", "name": "perks.choices.name", "description": "perks.choices.description" },
    { "id": "twoItems", "name": "perks.twoItems.name", "description": "perks.twoItems.description" },
    { "id": "lamp", "name": "perks.lamp.name", "description": "perks.lamp.description" }
]

global.active_perks = []
global.hovered_perk = undefined

// if perk needs a state, place it here
// TODO: when these are done, move it to room reaction code instead
global.perk_state = {
    // Example
    //"twoToTwo": { used_times: 0 }
    // global.perk_state.twoToTwo.usedTimes += 1
}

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
            obj_control.player_max_hp += 5
            break;
    }
}

function is_perk_active(perk_id) {
    return array_get_index(global.active_perks, perk_id) > -1
}

function get_perk_info(perk_id) {
    var index = _get_perk_index_by_id(perk_id)
    if (index > -1) {
        return global.perk_list[index]
    }
    
    return undefined
}

function get_random_perk() {
    var perk_id = array_choose(global.perk_list).id
    
    while (array_get_index(global.active_perks, perk_id) > -1) {
        perk_id = array_choose(global.perk_list).id
    }
    
    return {
        id: perk_id,
        index: _get_perk_index_by_id(perk_id)
    }
}

// Local helper
function _get_perk_index_by_id(perk_id) {
    return array_find_index(global.perk_list, method({ perk_id }, function(item) {
        return item.id == perk_id
    }))
}