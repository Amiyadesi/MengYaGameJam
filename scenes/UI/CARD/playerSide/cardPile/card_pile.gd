extends Control

class_name CardPile

var pile:Array[int]
@onready var card_back: TextureRect = $cardBack


func _ready() -> void:
	pile.clear()
	pile.append_array(PlayerData.card_pile.duplicate_deep())


func _physics_process(_delta: float) -> void:
	check_pile()


func check_pile():
	if pile.is_empty():
		pile.append_array(PlayerData.card_pile.duplicate_deep())
