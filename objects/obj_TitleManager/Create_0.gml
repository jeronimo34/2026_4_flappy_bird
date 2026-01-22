/// @description Insert description here
// You can write your code in this editor
// 1. ルームの基準サイズ（維持したい比率）
var _base_w = room_width;
var _base_h = room_height;

// 2. 現在のブラウザ（ウィンドウ）のサイズを取得
var _bw = browser_width
var _bh = browser_height
//show_message(_bh)

// 3. 比率を計算（アスペクト比維持）
var _aspect = _base_w / _base_h;
    
var _nw = _bw;
var _nh = _bw / _aspect;

// もし高さがブラウザを突き抜けたら、高さ基準で再計算
if (_nh > _bh) {
    _nh = _bh;
    _nw = _bh * _aspect;
}

// 1. ウィンドウ（キャンバスの実寸）をリサイズ
window_set_size(_nw, _nh);

// 3. GUIの座標系をルームサイズに固定（UI崩れ防止）
display_set_gui_size(_base_w, _base_h);

// 4. HTML5限定：キャンバスの位置をブラウザの中央に強制する
if (os_browser != browser_not_a_browser) {
    // キャンバス要素を画面中央に配置するスタイルを設定
    window_center(); 
}