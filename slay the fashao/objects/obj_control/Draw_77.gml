var _ww = window_get_width();
var _wh = window_get_height();
if (_ww <= 0 || _wh <= 0) exit;

var _sw = surface_get_width(application_surface);
var _sh = surface_get_height(application_surface);
var _scale = min(_ww / _sw, _wh / _sh);
var _dw = _sw * _scale;
var _dh = _sh * _scale;
var _dx = (_ww - _dw) * 0.5;
var _dy = (_wh - _dh) * 0.5;

var _src = application_surface;

if (death_amount > 0 || impact_timer > 0)
{
    if (surface_exists(surf_fx) && (surface_get_width(surf_fx) != _sw || surface_get_height(surf_fx) != _sh))
        surface_free(surf_fx);
    if (!surface_exists(surf_fx))
        surf_fx = surface_create(_sw, _sh);

    surface_set_target(surf_fx);
    gpu_set_blendenable(false);
    shader_set(sh_effects);
    shader_set_uniform_f(u_tint, death_color[0], death_color[1], death_color[2]);
    shader_set_uniform_f(u_amount, death_amount);
    shader_set_uniform_f(u_impact, impact_timer > 0 ? 1.0 : 0.0);
    draw_surface(application_surface, 0, 0);
    shader_reset();
    gpu_set_blendenable(true);
    surface_reset_target();

    _src = surf_fx;
}

draw_clear(c_black);
shader_set(sh_grit);
shader_set_uniform_f(u_time, (current_time / 1000) mod 3600);
shader_set_uniform_f(u_res, _sw, _sh);
draw_surface_ext(_src, _dx, _dy, _scale, _scale, 0, c_white, 1);
shader_reset();


// PREV SHADER CODE BELOW, NEW ABOVE

//var _ww = window_get_width();
//var _wh = window_get_height();
//// window minimized
//if (_ww <= 0 || _wh <= 0) exit; 
//var _sw = surface_get_width(application_surface);
//var _sh = surface_get_height(application_surface);
//var _scale = min(_ww / _sw, _wh / _sh);
//var _dw = _sw * _scale;
//var _dh = _sh * _scale;
//var _dx = (_ww - _dw) * 0.5;
//var _dy = (_wh - _dh) * 0.5;
//draw_clear(c_black);
//shader_set(sh_effects);
//shader_set_uniform_f(u_tint, death_color[0], death_color[1], death_color[2]);
//shader_set_uniform_f(u_amount, death_amount);
//shader_set_uniform_f(u_impact, impact_timer > 0 ? 1.0 : 0.0);
//draw_surface_ext(application_surface, _dx, _dy, _scale, _scale, 0, c_white, 1);

if (global.screenshot_path != "") {
    screen_save(global.screenshot_path);
    global.screenshot_path = "";
}

shader_reset();