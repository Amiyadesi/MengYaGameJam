extends Node

const CardResourcePath := "res://resources/card_resourse/"
const BuffResourcePath := "res://resources/buff_resource/"
const EnemyResourcePath := "res://resources/enemy_battle_resourse/"

var card_resources_array:Array[CardResource]
var buff_resources_array:Array[BuffResource]
var enemy_resources_array:Array[EnemyBattleResource]
var card_effect_registry:Dictionary[int, Dictionary] = {}
var probability_card:Array[int] = [40,30,25,5]

func _ready() -> void:
	load_resource()


func get_random_box_num(array:Array[int]) -> int:
	var num:int = 0
	var sum:int = 0
	for i in array:
		sum += i
	var rand_num:int = randi_range(1,sum)
	while rand_num - array[num] > 0:
		rand_num -= array[num]
		num += 1
	#var box:Array[int] = []
	#for count in array.size():
		#for i in range(array[count]):
			#box.append(count)
	#
	#box.shuffle()
	#num = box[0]
	
	return num


func load_resource() -> void:
	var index = 1
	while ResourceLoader.exists(CardResourcePath+str(index)+".tres"):
		var card_resource = load(CardResourcePath+str(index)+".tres")
		card_resources_array.append(card_resource)
		index += 1
	build_card_effect_registry()
	index = 1
	while ResourceLoader.exists(BuffResourcePath+str(index)+".tres"):
		var buff_resource = load(BuffResourcePath+str(index)+".tres")
		buff_resources_array.append(buff_resource)
		index += 1
	index = 1
	while ResourceLoader.exists(EnemyResourcePath+str(index)+".tres"):
		var enemy_resource = load(EnemyResourcePath+str(index)+".tres")
		enemy_resources_array.append(enemy_resource)
		index += 1

func get_rand_card_resource() -> CardResource:
	return card_resources_array.pick_random().duplicate_deep()

func build_card_effect_registry() -> void:
	card_effect_registry.clear()
	for card_resource in card_resources_array:
		var script_path := ""
		if card_resource.effect_script != null:
			script_path = card_resource.effect_script.resource_path
		card_effect_registry[card_resource.id] = {
			"description": card_resource.description,
			"script_path": script_path
		}

func get_rand_enemy_resource() -> EnemyBattleResource:
	return enemy_resources_array.pick_random().duplicate_deep()

func get_rand_resource_array_by_type(type: String,num: int,repeat: bool = false) -> Array[GameResource]:
	var index:int = 0
	var result_array:Array[GameResource] = []
	if type.to_lower() == "card":
		while index < num:
			var resource = card_resources_array.pick_random()
			if repeat:
				result_array.append(resource)
				index += 1
			elif result_array.has(resource) == false:
				result_array.append(resource)
				index += 1
	elif type.to_lower() == "buff":
		while index < num:
			var resource = buff_resources_array.pick_random()
			if repeat:
				result_array.append(resource)
				index += 1
			elif result_array.has(resource) == false && PlayerData.buff_array.has(resource) == false:
				result_array.append(resource)
				index += 1
	return result_array.duplicate_deep()

func get_card_resource_by_id(id:int) -> CardResource:
	for i in card_resources_array:
		if i.id == id:
			return i.duplicate_deep()
	return null

func get_buff_resource_by_id(id:int) -> BuffResource:
	for i in buff_resources_array:
		if i.id == id:
			return i
	return null

func get_enemy_resource_by_id(id:int) -> EnemyBattleResource:
	for i in enemy_resources_array:
		if i.id == id:
			return i.duplicate_deep()
	return null

func get_rand_card_resource_with_quality() -> CardResource:
	var quality = get_random_box_num(probability_card)
	var quality_card_array = card_resources_array.filter(func(a:CardResource): return a.quality == quality)
	var resource = quality_card_array.pick_random().duplicate_deep()
	return resource
