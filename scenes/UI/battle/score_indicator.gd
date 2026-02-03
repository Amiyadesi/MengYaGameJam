class_name  ScoreIndicator
extends Label

@export var points_per_life : int
@export var duration: float = 1.0
@export var default_color:Color = Color.YELLOW
@export var increasing_color: Color = Color.GREEN_YELLOW
@export var decreasing_color: Color = Color.BLACK



var real_score: int = 0:set = _set_real_points
var _fake_score: int = 0:set = _set_fake_points
var _tween: Tween

#func _init() -> void:
	#DamageManager.player_revive.connect(on_player_revive.bind())

func _ready() -> void:
	set_text_to_zero()

func add_100():
	_set_real_points(100)

func decrease_100():
	_set_real_points(-100)

func _set_real_points(points: int) -> void:
	real_score += points
	if real_score < 0:
		real_score = 0
	_show_animation()

func _show_animation() -> void:
	if _tween && _tween.is_valid():
		_tween.kill()
	self_modulate = increasing_color if real_score > _fake_score else  decreasing_color
	_tween = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	_tween.tween_property(self,"_fake_score", real_score, duration)
	_tween.finished.connect(func(): self_modulate = default_color)

func _set_fake_points(points: int) -> void:
	_fake_score = points
	text = "当前分数:" + str(_fake_score)

#func on_player_revive() -> void:
	#_set_real_points(-points_per_life)
	#points_per_life += 500
	
func score_change(points: int) -> void:
	real_score = points

func set_text_to_zero() -> void:
	text = "当前分数:"

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("1"):
		add_100()
	elif event.is_action_pressed("2"):
		decrease_100()
