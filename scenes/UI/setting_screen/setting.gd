extends Control

@onready var player_color_picker: ColorPickerButton = %PlayerColorPicker
@onready var enemy_color_picker: ColorPickerButton = %EnemyColorPicker
@onready var return_button: Button = $ReturnButton
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	return_button.pressed.connect(exit)
	player_color_picker.color_changed.connect(func(color: Color): 
		SaveManager.current_setting.set("PlayerColor",color)
		SaveManager.setting_change.emit()
		)
	enemy_color_picker.color_changed.connect(func(color: Color): 
		SaveManager.current_setting.set("EnemyColor",color)
		SaveManager.setting_change.emit()
	)
	




func exit() -> void:
	GuiTransitions.hide("set")
	animation_player.play_backwards("in")
	await animation_player.animation_finished
	get_parent().queue_free()
