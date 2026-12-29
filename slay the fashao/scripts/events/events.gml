function get_random_weighted_event() {
    static bag = [];

    var combats_per_bag = 18;
    var forks_per_bag = 4;
    var balances_per_bag = 4;
    var fountains_per_bag = 2;
    var perks_per_bag = 1;

    if (array_length(bag) == 0) {
        var specials = array_shuffle(array_concat(
            array_create(forks_per_bag, GameState.FORK),
            array_create(balances_per_bag, GameState.BALANCE),
            array_create(fountains_per_bag, GameState.FOUNTAIN),
            array_create(perks_per_bag, GameState.PERK)
        ));

        var specials_per_bag = array_length(specials);

        if (specials_per_bag > combats_per_bag) {
            throw "specials per bag exceed combats_per_bag";
        }

        var gaps = array_shuffle(array_concat(
            array_create(specials_per_bag, true),
            array_create(combats_per_bag - specials_per_bag, false)
        ));

        for (var i = 0; i < combats_per_bag; i++) {
            array_push(bag, GameState.COMBAT);
            if (gaps[i]) array_push(bag, array_pop(specials));
        }
    }

    return array_pop(bag);
}

// Two different fork options, unrelated to events
function get_fork_options() {
    var combat_weight = 4;
    var balance_weight = 3;
    var fountain_weight = 2;
    var perk_weight = 1;

    var pool = array_concat(
        array_create(combat_weight, GameState.COMBAT),
        array_create(balance_weight, GameState.BALANCE),
        array_create(fountain_weight, GameState.FOUNTAIN),
        array_create(perk_weight, GameState.PERK)
    );

    // 50% chance to skip duplicate check and spawn two of the same fork events
    if (random(1) > 0.5) {
        var first = array_choose(pool);
        var second = array_choose(pool);
    
        while (second == first) {
            second = array_choose(pool);
        }
    
        return [first, second];
    }

    return [
        array_choose(pool),
        array_choose(pool)
    ]
}

// Convert GameState event to a TokenType
function get_event_token(event) {
    switch(event) {
        case GameState.COMBAT: 
            return TokenType.EVENT_COMBAT
        case GameState.WALK: 
            return TokenType.EVENT_WALK
        case GameState.BALANCE: 
            return TokenType.EVENT_BALANCE    
        case GameState.PERK: 
            return TokenType.EVENT_PERK
        case GameState.FOUNTAIN: 
            return TokenType.EVENT_FOUNTAIN
        case GameState.FORK: 
            return TokenType.EVENT_FORK
        default:
            log("WE GOT UNKNOWN TOKEN FOR EVENT")
            log(event)    
    }
}

// Convert TokenType to GameState
function get_token_event(token) {
    switch(token) {
        case TokenType.EVENT_COMBAT:
            return GameState.COMBAT;
        case TokenType.EVENT_WALK:
            return GameState.WALK;
        case TokenType.EVENT_BALANCE:
            return GameState.BALANCE;
        case TokenType.EVENT_PERK:
            return GameState.PERK;
        case TokenType.EVENT_FOUNTAIN:
            return GameState.FOUNTAIN;
        case TokenType.EVENT_FORK:
            return GameState.FORK;
        default:
            log("WE GOT UNKNOWN EVENT FOR TOKEN");
            log(token);
    }
}

function get_event_description(event) {
    switch(event) {
        case GameState.COMBAT: 
            return global.t("event.combat.text")
        case GameState.WALK: 
            return global.t("event.walk.text")
        case GameState.FOUNTAIN: 
            return global.t("event.fountain.text") 
        case GameState.FORK: 
            return global.t("event.fork.text") 
        case GameState.OVER: 
            return global.t("event.over.text") 
        case GameState.PERK:
            return global.t("event.perk.text")    
        case GameState.START:
            return global.t("event.start.text")
        default:
            log("WE GOT UNKNOWN TOKEN FOR EVENT DESCRIPTION")
            log(event)    
    }
}

function get_token_name(token) {
    switch(token) {
        case TokenType.STRENGTH: return "strength"
        case TokenType.ENDUREANCE: return "endurance"
        case TokenType.STAMINA: return "stamina"
        case TokenType.WISDOM: return "wisdom"
        case TokenType.INTELIGENCE: return "inteligence"
    }
} 