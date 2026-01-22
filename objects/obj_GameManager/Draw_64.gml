/// @description Insert description here
// You can write your code in this editor
switch(state){
	case 0:
		// ゲーム開始前
		
	break;
	case 1:
		// ゲーム中
		draw_set_colour(c_white)
		draw_text(0,0,"SCORE: " + string(game_score));
	break;
	case 2:
		
		var _gui_w = display_get_gui_width()
		var _gui_h = display_get_gui_height()
		// ゲームオーバー
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		
		var _offset_x = -1
		var _offset_y = -1
		draw_set_colour(c_black)
		draw_text(_gui_w*0.5+_offset_x,area_ey+_offset_y,"SCORE: " + string(game_score));
		draw_text(_gui_w*0.5+_offset_x,area_ey + 50+_offset_y,"Push to Title");		

		_offset_x = 1
		_offset_y = -1
		draw_text(_gui_w*0.5+_offset_x,area_ey+_offset_y,"SCORE: " + string(game_score));
		draw_text(_gui_w*0.5+_offset_x,area_ey + 50+_offset_y,"Push to Title");		

		_offset_x = 1
		_offset_y = 1
		draw_text(_gui_w*0.5+_offset_x,area_ey+_offset_y,"SCORE: " + string(game_score));
		draw_text(_gui_w*0.5+_offset_x,area_ey + 50+_offset_y,"Push to Title");		

		_offset_x = -1
		_offset_y = 1
		draw_text(_gui_w*0.5+_offset_x,area_ey+_offset_y,"SCORE: " + string(game_score));
		draw_text(_gui_w*0.5+_offset_x,area_ey + 50+_offset_y,"Push to Title");		
		
		draw_set_colour(c_white)
		draw_text(_gui_w*0.5,area_ey,"SCORE: " + string(game_score));
		draw_text(_gui_w*0.5,area_ey + 50,"Push to Title");
		
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
	break;
	default:
	break;
}