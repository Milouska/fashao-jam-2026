var _ww = window_get_width();
var _wh = window_get_height();
if (_ww <= 0 || _wh <= 0) exit; // window minimized

var _sw = surface_get_width(application_surface);
var _sh = surface_get_height(application_surface);
var _scale = min(_ww / _sw, _wh / _sh);
var _dx = floor((_ww - _sw * _scale) * 0.5);
var _dy = floor((_wh - _sh * _scale) * 0.5);

draw_clear(c_black);
shader_set(sh_post);
shader_set_uniform_f(u_tint, death_color[0], death_color[1], death_color[2]);
shader_set_uniform_f(u_amount, death_amount);
shader_set_uniform_f(u_impact, impact_timer > 0 ? 1.0 : 0.0);
shader_set_uniform_f(u_time, (current_time / 1000) mod 3600);
shader_set_uniform_f(u_res, _sw, _sh);
draw_surface_ext(application_surface, _dx, _dy, _scale, _scale, 0, c_white, 1);
shader_reset();

if (global.screenshot_path != "") {
    screen_save(global.screenshot_path);
    global.screenshot_path = "";
}