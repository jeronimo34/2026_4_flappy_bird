/// @description Insert description here
// You can write your code in this editor

var _game_state = 0
with(obj_GameManager){
	_game_state = state
}

if _game_state != 2 {
	var _nx = x + vx
	if _nx < -w {
		instance_destroy()
	}
	x = _nx
}
