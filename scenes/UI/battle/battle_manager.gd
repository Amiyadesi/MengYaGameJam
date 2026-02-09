extends Control

@onready var chose_screen: CanvasLayer = $ChoseScreen
@onready var battle: CardGameManager = $Battle
@onready var animation_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_player.play("enter_3")
	await chose_screen.chosen_event
	animation_player.play("in_battle")
	battle.cardgameFinish.connect(on_card_game_finish)


func on_card_game_finish() -> void:
	animation_player.play_backwards("in_battle")
