// TODO: fade out animation (opacity + 10px down). The items except this one should disappear first while this one gets bigger and fades away and then the game begins

start_x = x
start_y = y
end_x = x
end_y = y

// variable `type` is inserted via instance creation method
hovering = false
hover_col = make_color_rgb(45,45,45)
padding = 10

target_y = y + 15
alpha = 0

selected = false

function spawn_random_perk() {
    var perk = get_random_perk()
    var inst = instance_create_depth(room_width / 2, room_width / 2, 0, obj_perk)
    inst.perk = perk
    inst.selected = true
    inst.target_x = get_perk_target_x(0)
    inst.target_y = get_perk_target_y(0)
    
    with(obj_control) {
      add_perk(perk.id)
    }
}

function select_start(option_id) {
  selected = true
  global.selected_hand = id

  log(string("Starting with {0}", option_id))

  switch(option_id) {
    case "perk": 
      spawn_random_perk()
    break

    case "strong":
      obj_control.strength += 1
      obj_control.endurance += 1
    break

    case "smart":
      obj_control.inteligence += 2
    break

    case "deal":
      obj_control.inteligence = 0
      spawn_random_perk()
      call_later(5, time_source_units_frames, spawn_random_perk)
    break

    case "anger":
      obj_control.strength += 3
      obj_control.endurance = 0
    break

    case "timeout":
      obj_control.stamina += 3
      obj_control.inteligence = 0
    break
  }

  
  call_later(20, time_source_units_frames, function() {
    with (obj_start_item) {
      instance_destroy()
    }

    obj_control.end_player_turn();
      obj_control.start_event(GameState.WALK)
  })
}

