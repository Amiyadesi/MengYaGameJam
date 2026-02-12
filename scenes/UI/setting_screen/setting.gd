extends Control



@onready var player_color_picker: ColorPickerButton = %PlayerColorPicker
@onready var enemy_color_picker: ColorPickerButton = %EnemyColorPicker
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var texture_rect_2: TextureRect = $TextureRect2
@onready var texture_rect_3: TextureRect = $TextureRect3
@onready var center_point: Control = $CenterPoint
@onready var back_menu: Button = %BackMenu
@onready var return_button: Button = %ReturnButton
@onready var difficult_button: ShaderButton = %DifficultButton


var is_in_menu:bool

# 椭圆轨迹参数
@export var ellipse_width: float = 300.0  # 椭圆宽度（水平半径）
@export var ellipse_height: float = 150.0  # 椭圆高度（垂直半径）
@export var orbit_speed: float = 0.5  # 旋转速度（弧度/秒）
@export var clockwise: bool = false  # true为顺时针，false为逆时针
@export_group("其他依赖")
@export var TransitionScene:PackedScene

var _angle_rect_2: float = 0.0  # texture_rect_2 的当前角度
var _angle_rect_3: float = PI  # texture_rect_3 的当前角度（初始在对面）

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_player.play("in")
	if is_in_menu:
		back_menu.visible = false
	SaveManager.load_settings()
	player_color_picker.color = SaveManager.current_setting.get("PlayerColor", Color.YELLOW)
	enemy_color_picker.color = SaveManager.current_setting.get("EnemyColor", Color.BLACK)
	return_button.pressed.connect(exit)
	player_color_picker.color_changed.connect(func(color: Color): 
		SaveManager.current_setting.set("PlayerColor",color)
		SaveManager.save_settings()
		SaveManager.setting_change.emit()
		)
	enemy_color_picker.color_changed.connect(func(color: Color): 
		SaveManager.current_setting.set("EnemyColor",color)
		SaveManager.save_settings()
		SaveManager.setting_change.emit()
	)
	back_menu.pressed.connect(func():
		var transition :Transition= TransitionScene.instantiate()
		transition.next_scene_path = "res://scenes/UI/start_menu/Menu.tscn"
		add_child(transition)
		)
	if SaveManager.current_setting.get("IsDifficult",false):
		difficult_button.change_text("困难模式")
	difficult_button.pressed.connect(func():
		if SaveManager.current_setting.get("IsDifficult",false):
			difficult_button.change_text("简单模式")
			SaveManager.current_setting.set("IsDifficult",false)
			SaveManager.save_settings()
		else:
			difficult_button.change_text("困难模式")
			SaveManager.current_setting.set("IsDifficult",true)
			SaveManager.save_settings()
		)


func _process(delta: float) -> void:
	_update_ellipse_orbit(delta)


func _update_ellipse_orbit(delta: float) -> void:
	var center := center_point.global_position
	
	# 根据顺逆时针方向更新角度
	var direction := -1.0 if clockwise else 1.0
	_angle_rect_2 += orbit_speed * delta * direction
	_angle_rect_3 += orbit_speed * delta * direction
	
	# 计算椭圆轨迹上的位置并更新 texture_rect_2
	if texture_rect_2:
		var pos_2 := _get_ellipse_position(center, _angle_rect_2)
		texture_rect_2.global_position = pos_2 - texture_rect_2.size / 2.0
	
	# 计算椭圆轨迹上的位置并更新 texture_rect_3
	if texture_rect_3:
		var pos_3 := _get_ellipse_position(center, _angle_rect_3)
		texture_rect_3.global_position = pos_3 - texture_rect_3.size / 2.0


func _get_ellipse_position(center: Vector2, angle: float) -> Vector2:
	# 椭圆参数方程: x = a * cos(θ), y = b * sin(θ)
	var x := center.x + ellipse_width * cos(angle)
	var y := center.y + ellipse_height * sin(angle)
	return Vector2(x, y)




func exit() -> void:
	animation_player.play("in",-1,-3)
	await get_tree().create_timer(1).timeout
	get_parent().queue_free()
