/// @description Insert description here
// You can write your code in this editor
var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();

draw_set_font(fnt_default)
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(_gui_w*0.5,_gui_h*0.5,"Flappy Bird");
draw_text(_gui_w*0.5,_gui_h*0.5+50,"Push to Start");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
