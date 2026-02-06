extends Control

@onready var chose_screen: CanvasLayer = $ChoseScreen
@onready var battle: Control = $Battle
@onready var animation_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#animation_player.play("enter_3")
	await GameEvent.chosen_event
	animation_player.play("in_battle")
