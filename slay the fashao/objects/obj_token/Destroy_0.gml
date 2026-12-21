if (obj_control.game_state == GameState.COMBAT) {
    obj_control.stats.tokens_sliced += 1
}
/*
with(obj_trident) {
	if (target = other.id) {
		vspeed = - random_range(3,4);
	}
}