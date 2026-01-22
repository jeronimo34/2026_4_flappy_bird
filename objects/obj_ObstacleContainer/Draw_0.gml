/// @description Insert description here
// You can write your code in this editor



var _ob1_sy = 0
var _ob1_ey = safe_sy

var _ob2_sy = safe_ey
var _ob2_ey = room_height

// ng area1
//draw_set_colour(c_red)
//draw_rectangle(x, _ob1_sy, x+w, _ob1_ey, false)
draw_sprite_ext(spr_Obstacle,0,x+100, _ob1_ey,1,1,180,c_white,1)

// safe area
//draw_set_colour(c_green)
//draw_rectangle(x, safe_sy, x+w, safe_ey, false)

// ng area2
//draw_set_colour(c_red)
//draw_rectangle(x,_ob2_sy, x+w,  _ob2_ey, false)
draw_sprite_ext(spr_Obstacle,0,x, _ob2_sy,1,1,0,c_white,1)
