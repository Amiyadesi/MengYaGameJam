extends Control



@onready var line_manager: LineManager = $LineManager
@onready var chosen_texture: TextureRect = $ChosenTexture


const could_place_range:int = 2


var board_lone:float
var block_size:float
var placement_mode: bool = true  # 放置模式开关

@export var is_difficult:bool = false
const easy_size:= 25
const difficult_size:= 50
var use_size:int

var chess_board: Array[Array] = []

# 放置信号
signal placement_confirmed(grid_pos: Vector2i)#返回x为列数，y为行数

const easy_count:int= 5
const difficult_count:int= 10
var use_step_count:int


signal enemyAction#连接用于控制enemy下棋行动#################################
signal win
signal lose 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemyAction.connect(enemy_action)
	init_broad()
	init_chess()
	placement_confirmed.connect(handle_play_pieces)


func init_broad():
	chess_board.clear()

	if is_difficult:
		use_size = difficult_size
		use_step_count = difficult_count
	else:
		use_size = easy_size
		use_step_count = easy_count
	
	line_manager.line_num = use_size
	
	for i in range(use_size):
		var row_data:Array[int] = []
		for j in range(use_size):
			row_data.append(0)
		chess_board.append(row_data)

	
	line_manager.init_draw_board()


func init_chess():
	board_lone = line_manager.BoardLone
	block_size = line_manager.block_size
	chosen_texture.size = Vector2(block_size,block_size)
	chosen_texture.visible = false
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property(chosen_texture,"modulate:a",.3,.3)
	tween.tween_property(chosen_texture,"modulate:a",.8,.3)



# Called every frame. 'delta' is the elapsed time since the previous frame.

func _process(_delta: float) -> void:
	show_making_a_move()
	


func handle_play_pieces(grid_pos: Vector2i):
	var row = grid_pos.y
	var column = grid_pos.x
	match chess_board[row][column]:
		1:
			print("玩家的位置,无法下子")
		0:
			print("空")
			if PlayerData.point > 1:
				if get_player_pieces_pos_array().size() < 1 or confirm_place_with_faction(1,row,column):
					PlayerData.point -= 1
					chess_board[row][column] = 1
					print("完成下子")

			else:
				print("点不足")

		-1:
			print("敌人的位置,转变")
			if PlayerData.point > 2:
				if get_player_pieces_pos_array().size() < 1 or confirm_place_with_faction(1,row,column):
					PlayerData.point -= 2
					chess_board[row][column] = 1
					print("完成下子")

			else:
				print("点不足")


func show_making_a_move():
	if not placement_mode:
		return
<<<<<<< HEAD
	
=======

	# 获取鼠标在 line_manager 局部坐标系中的位置
>>>>>>> 78262dee9710933f18546c13143d51a218176076
	var mouse_pos = line_manager.get_local_mouse_position() - - Vector2(block_size,block_size)/2
	
	if mouse_pos.x < 0 or mouse_pos.y < 0 or mouse_pos.x > board_lone or mouse_pos.y > board_lone:
		chosen_texture.visible = false
		return
	
	chosen_texture.visible = true
	
	var grid_x = int(mouse_pos.x / block_size)
	var grid_y = int(mouse_pos.y / block_size)
	
	
	var max_grid_index = int(line_manager.line_num) - 1
	grid_x = min(grid_x, max_grid_index)
	grid_y = min(grid_y, max_grid_index)
	
	var grid_world_pos = Vector2(
		grid_x * block_size,
		grid_y * block_size,
	)
<<<<<<< HEAD
	
	chosen_texture.global_position = line_manager.global_position + grid_world_pos - Vector2(block_size,block_size)/2  
	
	if Input.is_action_just_pressed("ui_accept"):
=======

	# 更新 chosen_texture 的位置
	chosen_texture.global_position = line_manager.global_position + grid_world_pos - Vector2(block_size,block_size)/2  
	
	# 检测点击进行放置
	if Input.is_action_just_released("ui_accept") or Input.is_action_just_released("left_click"):
>>>>>>> 78262dee9710933f18546c13143d51a218176076
		placement_confirmed.emit(Vector2i(grid_x, grid_y))
		print(Vector2i(grid_x, grid_y))
		print(grid_world_pos)



func confirm_place_with_faction(faction:int, row:int, column:int) -> bool:
	var result = false

	if row < 0 or row >= use_size or column < 0 or column >= use_size:
		print("错误：目标位置超出棋盘范围")
		return result

	var left_col = max(0, column - could_place_range)
	var right_col = min(use_size - 1, column + could_place_range)
	var top_row = max(0, row - could_place_range)
	var bottom_row = min(use_size - 1, row + could_place_range)

	# 3. 遍历正方形范围内的所有格子
	for check_row in range(top_row, bottom_row + 1):
		for check_col in range(left_col, right_col + 1):
			if check_row == row and check_col == column:
				continue
			
			if chess_board[check_row][check_col] == faction:
				result = true
				return result
	
#	print("验证失败：位置周围无同阵营棋子")
	return result



# 切换放置模式
func set_placement_mode(enabled: bool) -> void:
	placement_mode = enabled
	if not enabled:
		chosen_texture.visible = false


func _input(event: InputEvent) -> void:
	if event.is_action_released("1"):
		print("玩家面积：",handle_area(true))
		print("敌人面积：",handle_area(false))
	
	if event.is_action_released("2"):
		enemyAction.emit()
	
	if event.is_action_released("3"):
		print(chess_board)


#region 算棋子占有面积
func handle_area(is_player:bool):
	var pos_array
	if is_player:
		pos_array = get_player_pieces_pos_array()
	else:
		pos_array = get_enemy_pieces_pos_array()
	
	var area = calc_max_enclosed_area(pos_array)

	return area

func get_player_pieces_pos_array() -> Array[Vector2]:
	var player_pieces:Array[Vector2]
	for i in range(use_size):
		for j in range(use_size):
			if chess_board[i][j] == 1:
				player_pieces.append(Vector2(i,j))

	return player_pieces


func get_enemy_pieces_pos_array() -> Array[Vector2]:
	var enemy_pieces:Array[Vector2]
	for i in range(use_size):
		for j in range(use_size):
			if chess_board[i][j] == -1:
				enemy_pieces.append(Vector2(i,j))

	return enemy_pieces



func calc_max_enclosed_area(points: Array[Vector2]) -> float:
	if points.size() < 3:
		return 0.0

	var hull = convex_hull(points)
	return polygon_area(hull)

# 凸包：Andrew 单调链算法
func convex_hull(points: Array[Vector2]) -> Array[Vector2]:
	points = points.duplicate()

	# 按 x 从小到大，x 相同按 y 从小到大排序
	points.sort_custom(func(a:Vector2, b:Vector2):
		return a.x < b.x or (a.x == b.x and a.y < b.y)
	)

	var lower: Array[Vector2] = []
	for p in points:
		while lower.size() >= 2:
			var a = lower[-2]
			var b = lower[-1]
			if cross(b - a, p - b) <= 0:
				lower.pop_back()
			else:
				break
		lower.append(p)

	var upper: Array[Vector2] = []
	for i in range(points.size()-1, -1, -1):
		var p = points[i]
		while upper.size() >= 2:
			var a = upper[-2]
			var b = upper[-1]
			if cross(b - a, p - b) <= 0:
				upper.pop_back()
			else:
				break
		upper.append(p)

	lower.pop_back()
	upper.pop_back()
	return lower + upper

# 叉乘
func cross(a: Vector2, b: Vector2) -> float:
	return a.x * b.y - a.y * b.x


# 鞋带公式算多边形面积
func polygon_area(poly: Array[Vector2]) -> float:
	var n = poly.size()
	var area = 0.0
	for i in range(n):
		var j = (i + 1) % n
		area += poly[i].x * poly[j].y
		area -= poly[j].x * poly[i].y
	return abs(area) * 0.5


#endregion


func enemy_action():
	var count = use_step_count
	while count > 0:
		var places:Array[Vector2] = []
		if count >= 2:
			places = get_places_enemy_could_use(true)
		else:
			places = get_places_enemy_could_use(false)
		
		var place = places.pick_random()
		
		if chess_board[place.x][place.y] == 0:
			count -= 1
		elif chess_board[place.x][place.y] == 1:
			count -= 2
		chess_board[place.x][place.y] = -1

		check_win_or_lose()


func get_places_enemy_could_use(could_coverage:bool) -> Array[Vector2]:
	# 1. 预计算空位置列表，只计算一次
	var places: Array[Vector2] = []
	for i in range(use_size):
		for j in range(use_size):
			if chess_board[i][j] == 0 or (could_coverage and chess_board[i][j] == 1):
				places.append(Vector2(i, j))
				

	
	# 获取敌方棋子位置数组，只获取一次
	var enemy_pieces = get_enemy_pieces_pos_array()
	if enemy_pieces.size() == 0:
		return places
	
	# 2. 预计算基准值，避免循环内重复计算
	var base_area = handle_area(false)
	var max_incremental: float = 0
	var use_places: Array[Vector2] = []
	
	# 3. 复用数组，避免频繁创建销毁
	var temp_enemy_array = enemy_pieces.duplicate()
	
	for place in places:
		# 先快速判断位置是否合法，提前剪枝
		@warning_ignore("narrowing_conversion")
		if not confirm_place_with_faction(-1, place.x, place.y):
			continue
		
		# 复用数组：添加当前位置 -> 计算 -> 移除，避免重复创建
		temp_enemy_array.append(place)
		var current_area = calc_max_enclosed_area(temp_enemy_array)
		var current_incremental = current_area - base_area
		temp_enemy_array.pop_back()  # 移除最后添加的元素，复用数组
		
		# 4. 简化逻辑判断，减少分支
		if current_incremental > max_incremental:
			max_incremental = current_incremental
			use_places.clear()
			use_places.append(place)
		elif current_incremental == max_incremental:
			use_places.append(place)

	return use_places



func check_win_or_lose():
	var max_area = (use_size-1) * (use_size-1)
	var player_array:Array[Vector2] = get_player_pieces_pos_array()
	var enemy_array:Array[Vector2] = get_enemy_pieces_pos_array()
	var area_player = calc_max_enclosed_area(player_array)
	var area_enemy = calc_max_enclosed_area(enemy_array)
	
	@warning_ignore("integer_division")
	if area_player > max_area/2:
		print("player_win")
		win.emit()
	
	@warning_ignore("integer_division")
	if area_enemy > max_area/2:
		print("enemy_win")
		lose.emit()
	
