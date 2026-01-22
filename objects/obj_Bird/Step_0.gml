/// @description Insert description here
// You can write your code in this editor
var _game_state = 0
with(obj_GameManager){
	_game_state = state
}

switch(_game_state){
	case 0:
	{
		if mouse_check_button_pressed(mb_left) {
			vy = force_y
		}	
	}	
	break
	case 1:
	{
		vy += ay
		if mouse_check_button_pressed(mb_left) {
			vy = force_y
		}

		vy = clamp(vy, -max_vy, max_vy)
		var _ny = y + vy
		var _bbox_height = bbox_bottom-bbox_top
		_ny = clamp(_ny, 0+_bbox_height*0.5, room_height-_bbox_height*0.5)
		y = _ny
		image_angle = -60 * (vy / max_vy)
	
		// 当たり判定
		with(obj_ObstacleContainer){
			var _ob1_sy = 0
			var _ob1_ey = safe_sy

			var _ob2_sy = safe_ey
			var _ob2_ey = room_height
	
			if collision_rectangle(x,_ob1_sy, x+w, _ob1_ey, other, false, true) ||
				collision_rectangle(x,_ob2_sy, x+w, _ob2_ey, other, false, true) ||
				room_height-_bbox_height*0.5 <= _ny {
				// game over
				with(obj_GameManager){
					state = 2
					// 1秒後にcan_pressをtrueにする
					can_press = false
					alarm[0] = game_get_speed(gamespeed_fps)*1
				}
			} else if collision_rectangle(x,safe_sy, x+w, safe_ey, other, false, true) && !enter_safezone {
				enter_safezone = true
				with(obj_GameManager){
					game_score++
				}
			} else {
				// do nothing
			}
		}	
	}
	break
	case 2:
	{
		vy += ay
		vy = clamp(vy, -max_vy, max_vy)
		var _ny = y + vy
		var _bbox_height = bbox_bottom-bbox_top
		_ny = clamp(_ny, 0+_bbox_height*0.5, room_height-_bbox_height*0.5)
		y = _ny
		image_angle = -90 * (vy / max_vy)	
	}
	break
}


