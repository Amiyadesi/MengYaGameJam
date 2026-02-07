extends Node

signal not_drag

@export var card_pile:Array[CardResource] 

var is_drag:bool

func _ready() -> void:
	var test_card_resource = load("res://resources/card_resourse/16.tres")
	for i in range(10):
		card_pile.append(test_card_resource)
