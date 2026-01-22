
draw_set_alpha(text_alpha)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)

draw_set_colour(c_black)
var _offset_x = -1
var _offset_y = -1
draw_text(x+_offset_x,y-(1-text_alpha)*30+_offset_y,texts[idx])

_offset_x = 1
_offset_y = -1
draw_text(x+_offset_x,y-(1-text_alpha)*30+_offset_y,texts[idx])

_offset_x = -1
_offset_y = 1
draw_text(x+_offset_x,y-(1-text_alpha)*30+_offset_y,texts[idx])

_offset_x = 1
_offset_y = 1
draw_text(x+_offset_x,y-(1-text_alpha)*30+_offset_y,texts[idx])
		
draw_set_colour(c_white)
draw_text(x,y-(1-text_alpha)*30,texts[idx])

draw_set_alpha(1)
draw_set_halign(fa_left)
draw_set_valign(fa_top)