extends Node

class_name playerdata


@export var card_pile:Array[CardResourse] 


func _ready() -> void:
	var test_card_resource = preload("res://resources/card_resourse/0.tres")
	for i in range(4):
		card_pile.append(test_card_resource)
