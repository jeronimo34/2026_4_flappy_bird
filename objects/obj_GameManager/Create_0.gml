
// 0 = ゲーム開始前
// 1 = ゲーム中
// 2 = ゲームオーバー
state = 0;

spawn_interval = 70;
spawn_timer = 0;
max_enemy_num = 20

// どのくらい短くしていくか（1回ごとに1フレーム短くする例）
spawn_decrease = 1;

// 最短の間隔（これ以上短くならない限界値）
min_interval = 10;

game_timeover = 60;
game_elapsed_time = 0;
start_time = current_time;
game_score = 0
				
self.part_system = part_system_create(p_system)
part_system_clear(self.part_system)


area_w = 350
area_h = 125
area_sy = room_height*0.5-area_h*0.5
area_ey = room_height*0.5

miss_sx = (room_width-area_w)*0.5
miss_ex = miss_sx+area_w

good_sx = (room_width-area_w*0.4)*0.5
good_ex = good_sx+area_w*0.4

perfect_sx = (room_width-area_w*0.05)*0.5
perfect_ex = perfect_sx+area_w*0.05

bar_width = area_w * 0.025
bar_pos = miss_sx + bar_width*0.5
bar_spd = bar_width*0.5
bar_dir = 1

can_press = true