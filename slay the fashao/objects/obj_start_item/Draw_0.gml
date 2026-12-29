if (hovering || selected) {
  draw_rectangle_color(start_x, start_y, end_x, end_y, hover_col, hover_col, hover_col, hover_col, false)
}

draw_set_halign(fa_center)
draw_text(x, y, global.t(string("starting.{0}", type)))
draw_set_halign(fa_left)

