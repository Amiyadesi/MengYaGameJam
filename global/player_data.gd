extends Node

signal not_drag

@export var card_pile:Array[CardResource] 

var is_drag:bool

func _ready() -> void:
	for i in range(10):
		card_pile.append(ResourceManager.get_rand_resource_by_type("card"))
