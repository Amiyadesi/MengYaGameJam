extends Camera2D

# 相机参数
var min_zoom: float = 4.0
var max_zoom: float = 8.0
var zoom_speed: float = 0.1
var edge_scroll_speed: float = 100.0  # 边缘滚动的基础速度
var edge_distance: float = 50.0  # 触发边缘滚动的距离（像素）

var scroll_multiplier: float = 1.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# 获取屏幕大小并设置相机到中心
	var viewport_size = get_viewport_rect().size
	global_position = viewport_size / 2
	
	# 设置初始zoom
	zoom = Vector2.ONE * min_zoom


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# 处理鼠标滚轮缩放
	if Input.is_action_just_released("ui_scroll_down"):
		zoom_camera(zoom_speed)
	elif Input.is_action_just_released("ui_scroll_up"):
		zoom_camera(-zoom_speed)
	
	# 处理边缘自动滚动
	if Input.is_action_pressed("right_click"):
		scroll_multiplier = 2
	else:
		scroll_multiplier = 1
	handle_edge_scrolling(delta)


# 相机缩放函数
func zoom_camera(delta: float) -> void:
	var new_zoom = zoom.x + delta
	new_zoom = clamp(new_zoom, min_zoom, max_zoom)
	zoom = Vector2.ONE * new_zoom


# 处理边缘自动滚动
func handle_edge_scrolling(delta: float) -> void:
	var window_pos: Vector2 = DisplayServer.window_get_position()
	var window_size: Vector2 = get_window().size
	var mouse_pos: Vector2 = DisplayServer.mouse_get_position()
	
	# 计算鼠标相对于窗口的位置
	var relative_mouse_pos = mouse_pos - window_pos
	
	var move_direction = Vector2.ZERO
	
	# 检测8个方向的边缘
	# 左边缘
	if relative_mouse_pos.x < edge_distance:
		var dist_ratio = 1.0 - (relative_mouse_pos.x / edge_distance)
		move_direction.x -= dist_ratio
	# 右边缘
	if relative_mouse_pos.x > window_size.x - edge_distance:
		var dist_ratio = 1.0 - ((window_size.x - relative_mouse_pos.x) / edge_distance)
		move_direction.x += dist_ratio
	
	# 上边缘
	if relative_mouse_pos.y < edge_distance:
		var dist_ratio = 1.0 - (relative_mouse_pos.y / edge_distance)
		move_direction.y -= dist_ratio
	# 下边缘
	if relative_mouse_pos.y > window_size.y - edge_distance:
		var dist_ratio = 1.0 - ((window_size.y - relative_mouse_pos.y) / edge_distance)
		move_direction.y += dist_ratio
	
	# 如果有移动方向，则更新相机位置
	if move_direction != Vector2.ZERO:
		# 规范化方向（避免对角线移动速度过快）
		move_direction = move_direction.normalized()
		
		# 计算新位置
		var movement = move_direction * edge_scroll_speed * delta * scroll_multiplier
		var new_pos = global_position + movement
		
		# 限制相机移动范围
		new_pos = clamp_camera_position(new_pos)
		global_position = new_pos


# 限制相机位置在viewport_rect范围内
func clamp_camera_position(pos: Vector2) -> Vector2:
	var viewport_size = get_viewport_rect().size
	var half_viewport = viewport_size / (2.0 * zoom.x)
	
	# 计算相机可以移动的范围
	# 当zoom为min_zoom时，相机位置应该固定在中心
	# 当zoom > min_zoom时，根据zoom的大小限制移动范围
	
	if zoom.x <= 1:
		# zoom为最小值时，固定在中心
		return viewport_size / 2
	
	# 相机可见区域的半宽和半高
	var clamp_x = half_viewport.x
	var clamp_y = half_viewport.y
	
	# 限制相机位置
	var clamped_x = clamp(pos.x, clamp_x, viewport_size.x - clamp_x)
	var clamped_y = clamp(pos.y, clamp_y, viewport_size.y - clamp_y)
	
	return Vector2(clamped_x, clamped_y)
