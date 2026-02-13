extends Control

const TransitionScene := preload("res://scenes/UI/organ/Transition/TransitionScene.tscn")
const SettingScreen := preload("res://scenes/UI/setting_screen/setting_screen.tscn")

@onready var start: Button = %Start
@onready var setting: Button = %Setting
@onready var quit: Button = %Quit
@onready var thanks: Button = %Thanks
@onready var audio_stream_player: AudioStreamPlayer = $"../AudioStreamPlayer"
@onready var tutor: ShaderButton = %Tutor

var setting_screen:CanvasLayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start.pressed.connect(func():
		GuiTransitions.go_to("Empty")
		SaveManager.delete_save()
		var transition :Transition = TransitionScene.instantiate()
		transition.next_scene_path = "res://scenes/UI/chess_board/chess_board.tscn"
		add_child(transition)
		var tween = create_tween()
		tween.tween_property(audio_stream_player,"volume_linear",0,.5)
		)
	setting.pressed.connect(func():
		setting_screen = SettingScreen.instantiate()
		setting_screen.get_child(-1).is_in_menu = true
		add_child(setting_screen)
		)
	quit.pressed.connect(get_tree().quit)
	thanks.pressed.connect(GuiTransitions.go_to.bind("Thanks"))
	tutor.pressed.connect(GuiTransitions.go_to.bind("Tutor"))

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("esc"):
		if setting_screen == null:
			setting_screen = SettingScreen.instantiate()
			setting_screen.get_child(-1).is_in_menu = true
			add_child(setting_screen)
		else:
			setting_screen.get_child(-1).exit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
