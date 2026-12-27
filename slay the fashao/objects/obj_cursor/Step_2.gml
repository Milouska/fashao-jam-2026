var c_dist = point_distance(mouse_x, mouse_y, mouse_xprevious, mouse_yprevious);
if (c_dist < 10) {
	cursor_ang = point_direction(mouse_xprevious, mouse_yprevious, mouse_x, mouse_y);
	mouse_xprevious = mouse_x;
	mouse_yprevious = mouse_y;
}

mouse_xprevious = mouse_x;
mouse_yprevious = mouse_y;