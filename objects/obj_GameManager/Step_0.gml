/// @description Insert description here
// You can write your code in this editor

switch(state){
	case 0:
		// ゲーム開始前
		if mouse_check_button_pressed(mb_left){
			state = 1
		}
	break;
	case 1:
		// ゲーム中
		spawn_timer-=1;

		// 
		if (spawn_timer <= 0) {
			var _ofs = 100
			var _obs = instance_create_layer(x,y,"Instances",obj_ObstacleContainer)
			with(_obs){
				safe_sy = irandom_range(_ofs, room_height-safe_h-_ofs)
				safe_ey = safe_sy + safe_h
			}
			
		    // タイマーをリセット（新しい間隔をセット）
		    spawn_timer = spawn_interval;
		}
		
	break;
	case 2:
		// ゲームオーバー
		 if mouse_check_button_pressed(mb_left) && can_press {
			room_goto(room_title);
		}
	break;
	default:
	break;
}


