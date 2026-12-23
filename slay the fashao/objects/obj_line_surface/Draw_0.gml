var a = 0;
with(obj_line) {
	if (draw_id = other.draw_id)
		a = image_alpha;
}
draw_set_alpha(a)
draw_surface(surf, 0, 0);
draw_set_alpha(1)