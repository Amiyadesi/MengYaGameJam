extends Node

const CardResourcePath := "res://resources/card_resourse/"
const BuffResourcePath := "res://resources/buff_resource/"

var card_resources_array:Array[CardResource]
var buff_resources_array:Array[BuffResource]

func _ready() -> void:
	load_resource()


func load_resource() -> void:
	var index = 1
	while ResourceLoader.exists(CardResourcePath+str(index)+".tres"):
		var card_resource = load(CardResourcePath+str(index)+".tres")
		card_resources_array.append(card_resource)
		index += 1
	index = 1
	while ResourceLoader.exists(BuffResourcePath+str(index)+".tres"):
		var buff_resource = load(BuffResourcePath+str(index)+".tres")
		buff_resources_array.append(buff_resource)
		index += 1

func get_rand_resource_by_type(type: String) -> GameResource:
	if type.to_lower() == "card":
		return card_resources_array.pick_random().duplicate_deep()
	elif type.to_lower() == "buff":
		return buff_resources_array.pick_random().duplicate_deep()
	
	return null
		
