var str_w = string_width(type.text)
start_x = x - str_w / 2 - padding
start_y = y - padding

end_x = start_x + str_w + padding * 2
end_y = start_y + string_height(type.text) + padding * 2

hovering = point_in_rectangle(mouse_x, mouse_y, start_x, start_y, end_x, end_y)

if (!selected && hovering && mouse_check_button_pressed(mb_left)) {
  select_start(type.id)
  selected = true
}

alpha = lerp(alpha, 1, 0.05)
y = lerp(y, target_y, 0.05)