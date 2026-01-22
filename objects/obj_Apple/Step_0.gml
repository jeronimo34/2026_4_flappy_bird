/// @description Insert description here
// You can write your code in this editor

y += vspd;
/*
if place_meeting(x,y,obj_Player) {
	instance_destroy()
} else 
*/
if room_height - sprite_height*0.5 < y {
	// 地面との当たり判定
	instance_destroy()
} 




