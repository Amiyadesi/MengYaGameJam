extends Control

@onready var line_manager: Node2D = $LineManager
@onready var chosen_texture: TextureRect = $ChosenTexture

var board_lone:float
var block_size:float
var placement_mode: bool = true  # 放置模式开关

# 放置信号
signal placement_confirmed(grid_pos: Vector2i)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	board_lone = line_manager.BoardLone
	block_size = line_manager.block_size
	chosen_texture.size = Vector2(block_size,block_size)
	chosen_texture.visible = false
	var tween = create_tween()
	tween.set_loops()
	tween.tween_property(chosen_texture,"modulate:a",.3,.3)
	tween.tween_property(chosen_texture,"modulate:a",.8,.3)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not placement_mode:
		return
	
	# 获取鼠标在 line_manager 局部坐标系中的位置
	var mouse_pos = line_manager.get_local_mouse_position() - - Vector2(block_size,block_size)/2
	
	# 检查鼠标是否在棋盘范围内
	if mouse_pos.x < 0 or mouse_pos.y < 0 or mouse_pos.x > board_lone or mouse_pos.y > board_lone:
		chosen_texture.visible = false
		return
	
	chosen_texture.visible = true
	
	# 计算鼠标所在的格子索引，加上边缘补偿
	var grid_x = int(mouse_pos.x / block_size)
	var grid_y = int(mouse_pos.y / block_size)
	
	# 边缘补偿：line_num 条线产生 line_num-1 个间隔（格子），即 0 到 line_num-2
	var max_grid_index = int(line_manager.line_num) - 1
	grid_x = min(grid_x, max_grid_index)
	grid_y = min(grid_y, max_grid_index)
	
	# 计算格子的世界位置（在线的交界处，所以减去 block_size/2）
	var grid_world_pos = Vector2(
		grid_x * block_size,
		grid_y * block_size,
	)
	
	# 更新 chosen_texture 的位置
	chosen_texture.global_position = line_manager.global_position + grid_world_pos - Vector2(block_size,block_size)/2
	
	# 检测点击进行放置
	if Input.is_action_just_pressed("ui_accept"):
		placement_confirmed.emit(Vector2i(grid_x, grid_y))
		print(Vector2i(grid_x, grid_y))
		print(grid_world_pos)


# 切换放置模式
func set_placement_mode(enabled: bool) -> void:
	placement_mode = enabled
	if not enabled:
		chosen_texture.visible = false
