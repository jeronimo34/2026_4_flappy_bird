/// @description Insert description here
// You can write your code in this editor

var _nx = x + vx
var _ny = y + vy

if _nx < 0 + sprite_width*0.5 {
	_nx = sprite_width*0.5
	vx = -1 * vx
} else if room_width - sprite_width*0.5 < _nx {
	_nx = room_width - sprite_width*0.5
	vx = -1 * vx
}

if _ny < 0 + sprite_height*0.5 {
	_ny = sprite_height*0.5
	vy = -1 * vy
} else if room_height - sprite_height*0.5 < _ny {
	_ny = room_height - sprite_height*0.5
	vy = -1 * vy
}

var _other = instance_place(x + vx, y + vy, obj_Enemy);
if (_other != noone) {
    // 相手への角度を取得
    var _dir = point_direction(x, y, _other.x, _other.y);
    
    // 自分の速度ベクトルを相手と逆方向に反射させる
    // 簡易的な実装：現在の進行方向を衝突角の反対へ向ける
    var _current_dir = point_direction(0, 0, vx, vy);
    var _reflect_dir = _dir + 180; 
    
    // 速度（速さ）を維持したまま方向だけ変える
    var _spd = point_distance(0, 0, vx, vy);
    vx = lengthdir_x(_spd, _reflect_dir);
    vy = lengthdir_y(_spd, _reflect_dir);
	_nx = x + vx
	_ny = y + vy
}

x = _nx
y = _ny
